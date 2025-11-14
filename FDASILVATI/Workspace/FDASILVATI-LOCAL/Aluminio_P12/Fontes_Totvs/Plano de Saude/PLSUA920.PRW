#Include "Protheus.Ch"
#Include "ApWizard.Ch"
#Include "FileIO.Ch"

#Define CRLF	Chr(13)+Chr(10)

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  | PLSUA920 ╨ Autor Ё Pedro Alves 	     ╨ Data Ё 08/08/2012  ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Funcao principal da GeraГЦo de Arquivos CSV para o         ╨╠╠
╠╠╨          Ё Radar TISS.                                                ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё SigaPLS                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Function PLSUA920()

Local cError	:= ""
Local cWarning	:= ""
Local oWizard	:= Nil
Local oDtIni	:= Nil
Local oDtFim	:= Nil
Local oCodTUSS:= Nil
Local oDirDes	:= Nil
Local dDtIni	:= StoD("")
Local dDtFim	:= StoD("")
Local cDirDes	:= ""
Local cCodTUSS:= ""
Local nA		:= 0
Local bFinish	:=	{|| lGeraCsv := APls010Vld( dDtIni , dDtFim , cDirDes, cCodTUSS ) }
Local lGeraCsv	:= .F.

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montagem do Wizard.														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁWizard 01: Texto explicativo.											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFINE	WIZARD 	oWizard TITLE "PLS - Plano de Saude."																			;
       	HEADER 	"Radar TISS."			 																						;
       	MESSAGE	"GeraГЦo de Arquivos Radar TISS." 																				;
       	TEXT 	"Esta rotina tem o objetivo gerar arquivos na extensЦo CSV para o Radar TISS."							+CRLF+	;
       			"Nessa prСxima etapa serА necessАrio informar os principais campos para criar o arquivo."				+CRLF	;
       	NEXT	{||.T.} 																										;
       	FINISH 	{||.F.} 																										;
       	PANEL

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁWizard 02: Texto explicativo.											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CREATE 	PANEL 	oWizard																											;
       	HEADER 	"Radar TISS."			 																						;
       	MESSAGE	"GeraГЦo de Arquivos Radar TISS."																				;
        BACK 	{|| .T. }																										;
       	FINISH 	{|| Eval(bFinish)}						`																		;
       	PANEL


		@ 020,015 	SAY "Data De: "				OF oWizard:GETPANEL(02)	SIZE 060,009 				PIXEL
		@ 018,080 	MSGET oDtIni VAR dDtIni 	OF oWizard:GETPANEL(02)	SIZE 050,010 PICTURE "@D"	PIXEL

		@ 040,015 	SAY "Data AtИ: "			OF oWizard:GETPANEL(02)	SIZE 060,009 				PIXEL
		@ 038,080 	MSGET oDtFim VAR dDtFim 	OF oWizard:GETPANEL(02)	SIZE 050,010 PICTURE "@D"	PIXEL
	
	//	@ 060,015 	SAY "CСdigo(s) Tabela(s) TUSS: "	OF oWizard:GETPANEL(02)	SIZE 060,009 				PIXEL
	  //	@ 058,080 	MSGET oCodTUSS VAR cCodTUSS OF oWizard:GETPANEL(02)	SIZE 090,010 /*PICTURE "@!"*/	PIXEL
       
		//DEFINE SBUTTON FROM 058,090 TYPE 14 ENABLE OF oWizard:GETPANEL(02) ;
		//ACTION ( ;
		//	cCodTUSS := '001';
	//	)
       
		@ 060,015 	SAY "Destino: "				OF oWizard:GETPANEL(02)	SIZE 060,009 				PIXEL
		@ 058,080 	MSGET oDirDes VAR cDirDes 	OF oWizard:GETPANEL(02)	SIZE 180,010 /*PICTURE "@!"*/	PIXEL

		DEFINE SBUTTON FROM 078,250 TYPE 14 ENABLE OF oWizard:GETPANEL(02) ;
		ACTION ( ;
			cDirDes := AllTrim( cGetFile( '*.csv' , 'Informe o Local de Destino' , 1 , 'C:\' , .F. , nOR( GETF_LOCALHARD , GETF_RETDIRECTORY ) , .T. , .T. ) ) ,;
			IIf( !Empty(cDirDes) , Aviso( "ConfirmaГЦo do Destino:" , cDirDes , {"Ok"} ) , Nil ) ;
		)

oWizard:Activate()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁGera o Arquivo CSV.														  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lGeraCsv
	APls010Csv( dDtIni , dDtFim , cDirDes )
EndIf

Return()

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAPls010Csv╨Autor  ЁPedro Alves         ╨ Data Ё  08/14/12   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁFuncao que ira gerar as Questoes do Radar TISS.             ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function APls010Csv( dDtIni , dDtFim , cDirDes )

Local cArqExp		:= ""
Local nHandle		:= 0
Local nErase		:= 0

Default dDtIni		:= StoD("")
Default dDtFim		:= StoD("")
Default cDirDes		:= ""

If Empty(dDtIni) .Or. Empty(dDtFim) .Or. Empty(cDirDes)
	Aviso( "AtenГЦo!" , "NЦo foi possМvel iniciar o processamento. Verifique os ParБmetros informados e tente novamente." , {"Ok"} )
	Return()
EndIf

cArqExp := cDirDes + "Radar_TISS_"+ DtoS(dDtIni) +"_"+ DtoS(dDtFim) +"_"+ DtoS(date()) + StrTran( Time() , ":" , "" ) + ".csv"

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria o arquivo.													  		  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If	File( cArqExp )
	nErase 	:= FErase(cArqExp)
	nHandle := FCreate(cArqExp)
Else
	nHandle := FCreate(cArqExp)
EndIf

If ( nHandle < 0 )
	Aviso( "AtenГЦo!" , "NЦo foi possМvel gerar o arquivo:"+ CRLF +"["+ cArqExp +"]"+ CRLF +"Informar a Аrea de TI/ERP." , {"Fechar"} )
	Return()
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Questao 01.														  		  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
APls010Q01( nHandle , dDtIni , dDtFim )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Questao 02.														  		  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
APls010Q02( nHandle , dDtIni , dDtFim )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Questao 03.														  		  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
APls010Q03( nHandle , dDtIni , dDtFim )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁFecha o arquivo.															  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
FClose(nHandle)

Aviso( "AtenГЦo!" , "O Arquivo Radar TISS foi gerado com sucesso no diretСrio informado:" + CRLF + cDirDes , {"Fechar"} )

Return()

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Funcao    ЁAPls010Q01╨Autor  Ё Paulo Sampaio      ╨ Data Ё 17/08/2012  ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Monta Questao 01.									      ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё SigaPLS                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function APls010Q01( nHandle , dDtIni , dDtFim )

Local 	cLinhaAux	:= ""
Local 	aLinhaAux	:= {}
Local 	nI			:= 0
Local   cTabTus:= GetNewPar("MV_PLTUSS","10")
Local nReg := 0
cCodTus := ""
For nReg:=1 to Len(cTabTus)
	cCodTus += "'"+Subs(cTabTus,nReg,2)+"'"
	If ( nReg+2 ) <= Len(cTabTus)
		cCodTus += "," 
	Endif
	nReg+=2
Next nReg
//cCodTus := "%" + cCodTus + "%"               

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Questao 01.						 										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cLinhaAux := "QuestЦo 01;"

FWrite( nHandle , cLinhaAux + CRLF )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta o cabecalho da Questao 01. 										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cLinhaAux := "1.1. Grupos de eventos de atenГЦo Ю saЗde;"
cLinhaAux += "1.7 Valor dos eventos de atenГЦo Ю saЗde por origem;;;"
cLinhaAux += " TUSS;"

FWrite( nHandle , cLinhaAux + CRLF )

cLinhaAux := " ;1.8 Rede contratada/credenciada;1.9 ServiГo prСprio;1.10 Outras origens e Reembolso; 1.11 Valor exclusivamente com utilizaГЦo da TUSS;"

FWrite( nHandle , cLinhaAux + CRLF )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁGeracao das Queries para a Questao 01.                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁGrupo Evento: 1.2 Consulta		 							  			Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cEven := "1.2 Consulta"

For nI := 1 To 4
	Do Case
		Case(nI == 1 .Or. nI == 2)
			//здддддддддддддддддддддддддддддддддддддд©
			//Ё1.8 Rede contratada /credenciada    	 Ё
			//Ё1.9 ServiГo prСprio    	 				 Ё
			//юдддддддддддддддддддддддддддддддддддддды
			cQuery := " SELECT	SUM(BD6.BD6_VLRMAN) AS VALOR 								   			"
			cQuery += " FROM	"+RetSqlName("BR8")+" BR8 												"
			cQuery += " INNER	JOIN "+RetSqlName("BD6")+" BD6 											"
			cQuery += " ON		BD6.BD6_FILIAL	= '"+xFilial("BD6")+"' 									"
			cQuery += " AND		BD6.BD6_CODPAD	= BR8.BR8_CODPAD 										"
			cQuery += " AND		BD6.BD6_CODPRO	= BR8.BR8_CODPSA 										"
			cQuery += " AND		BD6.BD6_SITUAC	IN('1','3') 											"
			cQuery += " AND		BD6.BD6_FASE	IN ('3','4') 											"
			cQuery += " AND		BD6.BD6_TIPGUI	NOT IN ('03','04')  									"
			cQuery += " AND		BD6.BD6_CODLDP	<> '0002' 												"
			cQuery += " AND		BD6.D_E_L_E_T_	= '' 													"
		
			cQuery += " INNER	JOIN "+RetSqlName("BCI")+" BCI 											"
			cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"' 									"
			cQuery += " AND		BCI.BCI_DATREC	BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
			cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE 										"
			cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP 										"
			cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG 										"
			cQuery += " AND		BCI.BCI_CODRDA = BD6.BD6_CODRDA 										"
			cQuery += " AND		BCI.D_E_L_E_T_	= '' 													"
		
			cQuery += " INNER	JOIN "+RetSqlName("BAU")+" BAU "
			cQuery += " ON 		BAU.BAU_FILIAL = '"+xFilial("BAU")+"' "
			cQuery += " AND 	BAU.BAU_CODIGO  = BD6.BD6_CODRDA "
			cQuery += " AND 	BAU.BAU_RECPRO " + Iif(nI == 1,'!=','=') + " '1' "
			cQuery += " AND 	BAU.D_E_L_E_T_	= '' "
		
			cQuery += " WHERE	BR8.BR8_FILIAL	= '"+xFilial("BR8")+"' 									"
			cQuery += " AND		BR8.BR8_CLASIP IN('A1','A2','A11','A110','A111','A112','A113','A114','A115','A116','A117','A118','A119','A12','A120','A121','A122','A123','A124','A125','A13','A14','A15','A16','A17','A18','A19')  "
			cQuery += " AND		BR8.D_E_L_E_T_	= '' 													"
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁMonta linha de resposta de acordo com a query.				  			  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			APls010R01( @aLinhaAux , cQuery )
			
		Case(nI == 3)

			//здддддддддддддддддддддддддддддддддддддд©
			//Ё1.10 Outras origens e Reembolso    	 Ё
			//юдддддддддддддддддддддддддддддддддддддды
			cQuery := " SELECT	SUM(B45.B45_VLRPAG) AS VALOR 											"
			cQuery += " FROM	"+RetSqlName("BR8")+" BR8												"
			cQuery += " INNER	JOIN "+RetSqlName("B45")+" B45 											"
			cQuery += " ON		B45.B45_FILIAL	= '"+xFilial("B45")+"' 									"
			cQuery += " AND		B45.B45_CODPAD	= BR8.BR8_CODPAD										"
			cQuery += " AND		B45.B45_CODPRO	= BR8.BR8_CODPSA										"
			cQuery += " AND		B45.B45_DATPRO	BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"' 	"
			cQuery += " AND		B45.D_E_L_E_T_	= ''													"
			/*/
			cQuery += " INNER	JOIN "+RetSqlName("B44")+" B44											"
			cQuery += " ON		B44.B44_FILIAL	= '"+xFilial("B44")+"' 									"
			cQuery += " AND		B44.B44_OPEMOV	= B45.B45_OPEMOV										"
			cQuery += " AND		B44.B44_ANOAUT	= B45.B45_ANOAUT										"
			cQuery += " AND		B44.B44_MESAUT	= B45.B45_MESAUT										"
			cQuery += " AND		B44.B44_NUMAUT	= B45.B45_NUMAUT										"
			cQuery += " AND		B44.B44_DTDIGI	BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"' 	"
			cQuery += " AND		B44.D_E_L_E_T_	= ''													"
			/*/
			cQuery += " INNER	JOIN "+RetSqlName("BD5")+" BD5											"
			cQuery += " ON		BD5.BD5_FILIAL	= '"+xFilial("BD5")+"' 									"
			cQuery += " AND		BD5.D_E_L_E_T_	= ''											
			cQuery += " AND		BD5.BD5_CODOPE =  B45.B45_OPEMOV                                      "
			cQuery += " AND		BD5.BD5_CODLDP = B45.B45_CODLDP                                         "
			cQuery += " AND		BD5.BD5_CODPEG = B45.B45_CODPEG                                          "
			cQuery += " AND		BD5.BD5_NUMERO = B45.B45_NUMERO              
			
			cQuery += " WHERE	BR8.BR8_FILIAL	= '"+xFilial("BR8")+"' 									"
			cQuery += " AND		BR8.BR8_CLASIP IN('A1','A2','A11','A110','A111','A112','A113','A114','A115','A116','A117','A118','A119','A12','A120','A121','A122','A123','A124','A125','A13','A14','A15','A16','A17','A18','A19') "
			cQuery += " AND		BR8.D_E_L_E_T_	= ''													"
			cQuery += " AND		BD5.BD5_GUIINT = ''													"

			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁMonta linha de resposta de acordo com a query.				  			  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			APls010R01( @aLinhaAux , cQuery )

		Case(nI == 4)
			//здддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё1.11 Valor exclusivamente com utilizaГЦo da TUSS  Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддды
			cQuery := " SELECT	SUM(BD6.BD6_VLRMAN) AS VALOR 								   			"
			cQuery += " FROM	"+RetSqlName("BR8")+" BR8 												"
			cQuery += " INNER	JOIN "+RetSqlName("BD6")+" BD6 											"
			cQuery += " ON		BD6.BD6_FILIAL	= '"+xFilial("BD6")+"' 									"
			cQuery += " AND		BD6.BD6_CODPAD	= BR8.BR8_CODPAD 										"
			cQuery += " AND		BD6.BD6_CODPRO	= BR8.BR8_CODPSA 										"
			cQuery += " AND		BD6.BD6_SITUAC	IN('1','3') 											"
			cQuery += " AND		BD6.BD6_FASE	IN ('3','4') 											"
			cQuery += " AND		BD6.BD6_TIPGUI	NOT IN ('03','04')  
			cQuery += " AND		BD6.BD6_CODLDP	<> '0002' 												"
			cQuery += " AND		BD6.BD6_CODPAD  IN ("+cCodTus+") 										"
			cQuery += " AND		BD6.D_E_L_E_T_	= '' 													"
		
			cQuery += " INNER	JOIN "+RetSqlName("BCI")+" BCI 											"
			cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"' 									"
			cQuery += " AND		BCI.BCI_DATREC	BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
			cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE 										"
			cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP 										"
			cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG 										"
			cQuery += " AND		BCI.BCI_CODRDA = BD6.BD6_CODRDA 										"
			cQuery += " AND		BCI.D_E_L_E_T_	= '' 													"
		
			cQuery += " INNER	JOIN "+RetSqlName("BAU")+" BAU "
			cQuery += " ON 		BAU.BAU_FILIAL = '"+xFilial("BAU")+"' "
			cQuery += " AND 	BAU.BAU_CODIGO  = BD6.BD6_CODRDA "
			cQuery += " AND 	BAU.D_E_L_E_T_	= '' "
		
			cQuery += " WHERE	BR8.BR8_FILIAL	= '"+xFilial("BR8")+"' 									"
			cQuery += " AND		BR8.BR8_CLASIP IN('A1','A2','A11','A110','A111','A112','A113','A114','A115','A116','A117','A118','A119','A12','A120','A121','A122','A123','A124','A125','A13','A14','A15','A16','A17','A18','A19')  "
			cQuery += " AND		BR8.D_E_L_E_T_	= '' 													"
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁMonta linha de resposta de acordo com a query.				  			  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			APls010R01( @aLinhaAux , cQuery )
	
	EndCase

Next nI

cLinhaAux := cEven + ";" 

For	nI := 1 To Len(aLinhaAux)

	cLinhaAux += Transform(aLinhaAux[nI],"@E 99,999,999.99") + ";"
	
Next nI

FWrite(nHandle,cLinhaAux+CRLF)
aLinhaAux:={}

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁGrupo Evento: 2 - Atendimento Ambulatorial.					  			  Ё
//ЁTipo de Rede: 1 - Rede propria / Rede Credenciada.						  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cEven := "1.3 Atendimento Ambulatorial"
For nI := 1 To 4
	Do case 
	Case (nI =1 .or. nI=2)
		cQuery := " SELECT	SUM(BD6.BD6_VLRMAN)	AS	VALOR	 										"
		cQuery += " FROM	"+RetSqlName("BR8")+"	BR8 											"
		cQuery += " INNER 	JOIN	"+RetSqlName("BD6")+"	BD6										"
		cQuery += " ON		BD6.BD6_FILIAL = '"+xFilial("BD6")+"' 									"
		cQuery += "	AND		BD6.BD6_CODPAD = BR8.BR8_CODPAD 										"
		cQuery += " AND		BD6.BD6_CODPRO = BR8.BR8_CODPSA											"
		cQuery += " AND		BD6.BD6_SITUAC IN ('1','3') 											"
		cQuery += " AND		BD6.BD6_TIPGUI NOT IN ('03','04')												"
		//cQuery += " AND		BD6.BD6_CODLDP <> '0002'											"
		cQuery += " AND		(BD6.BD6_FASE = '3' OR BD6.BD6_FASE = '4')							"
		cQuery += " AND		BD6.D_E_L_E_T_=' ' 														"
	
		cQuery += " INNER 	JOIN	"+RetSqlName("BCI")+"	BCI 									"
		cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'      							"
		cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE  										"
		cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP  										"
		cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG  										"
		cQuery += " AND		BCI.BCI_CODRDA = BD6.BD6_CODRDA 										"
		cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'"
		cQuery += " AND		BCI.D_E_L_E_T_ = ' ' 													"
	
		cQuery += " INNER	JOIN "+RetSqlName("BAU")+" BAU "
		cQuery += " ON 		BAU.BAU_FILIAL = '"+xFilial("BAU")+"' "
		cQuery += " AND 	BAU.BAU_CODIGO  = BD6.BD6_CODRDA "
		cQuery += " AND 	BAU.BAU_RECPRO " + Iif(nI == 1,'!=','=') + " '1' "
		cQuery += " AND 	BAU.D_E_L_E_T_	= '' "
	
		cQuery += " WHERE	BR8.BR8_FILIAL = '"+xFilial("BR8")+"'									"
		cQuery += "	AND		BR8.BR8_CLASIP = 'B' 													"
		cQuery += " AND		BR8.D_E_L_E_T_ = ' ' 													"
	
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁMonta linha de resposta de acordo com a query.				  			  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	//	APls010R01( @aLinhaAux , "2-Atendimento Ambulatorial" , Iif(nI == 1,"1-Rede Propria","1-Rede Contratada/Credenciada") , cQuery )
		APls010R01( @aLinhaAux , cQuery )
	                             
	Case (nI =3)

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁGrupo Evento: 2 - Atendimento Ambulatorial.					  			  Ё
		//ЁTipo de Rede: 3 - Reembolso.												  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cQuery := " SELECT	SUM(B45.B45_VLRPAG) AS VALOR 											"
		cQuery += " FROM	"+RetSqlName("BR8")+" BR8												"
		cQuery += " INNER	JOIN "+RetSqlName("B45")+" B45 											"
		cQuery += " ON		B45.B45_FILIAL	= '"+xFilial("B45")+"' 									"
		cQuery += " AND		B45.B45_CODPAD	= BR8.BR8_CODPAD										"
		cQuery += " AND		B45.B45_CODPRO	= BR8.BR8_CODPSA										"
		cQuery += " AND		B45.B45_DATPRO	BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"' 	"
		cQuery += " AND		B45.D_E_L_E_T_	= ''													"
		                                         
	   	cQuery += " INNER	JOIN "+RetSqlName("BD5")+" BD5											"
		cQuery += " ON		BD5.BD5_FILIAL	= '"+xFilial("BD5")+"' 									"
		cQuery += " AND		BD5.D_E_L_E_T_	= ''											
		cQuery += " AND		BD5.BD5_CODOPE =  B45.B45_OPEMOV                                      "
		cQuery += " AND		BD5.BD5_CODLDP = B45.B45_CODLDP                                         "
		cQuery += " AND		BD5.BD5_CODPEG = B45.B45_CODPEG                                          "
		cQuery += " AND		BD5.BD5_NUMERO = B45.B45_NUMERO             
		/*/
		cQuery += " INNER	JOIN "+RetSqlName("B44")+" B44											"
		cQuery += " ON		B44.B44_FILIAL	= '"+xFilial("B44")+"' 									"
		cQuery += " AND		B44.B44_OPEMOV	= B45.B45_OPEMOV										"
		cQuery += " AND		B44.B44_ANOAUT	= B45.B45_ANOAUT										"
		cQuery += " AND		B44.B44_MESAUT	= B45.B45_MESAUT										"
		cQuery += " AND		B44.B44_NUMAUT	= B45.B45_NUMAUT										"
		cQuery += " AND		B44.B44_DTDIGI	BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"' 	"
		cQuery += " AND		B44.D_E_L_E_T_	= ''													"
		/*/
		cQuery += " WHERE	BR8.BR8_FILIAL = '"+xFilial("BR8")+"'									"
		cQuery += "	AND		BR8.BR8_CLASIP = 'B' 													"
		cQuery += " AND		BR8.D_E_L_E_T_ = ' ' 													"
		cQuery += " AND		BD5.BD5_GUIINT = ' ' 													"
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁMonta linha de resposta de acordo com a query.				  			  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		APls010R01( @aLinhaAux , cQuery )
	Case (nI==4)
		
		cQuery := " SELECT	SUM(BD6.BD6_VLRMAN)	AS	VALOR	 										"
		cQuery += " FROM	"+RetSqlName("BR8")+"	BR8 											"
		cQuery += " INNER 	JOIN	"+RetSqlName("BD6")+"	BD6										"
		cQuery += " ON		BD6.BD6_FILIAL = '"+xFilial("BD6")+"' 									"
		cQuery += "	AND		BD6.BD6_CODPAD = BR8.BR8_CODPAD 										"
		cQuery += " AND		BD6.BD6_CODPRO = BR8.BR8_CODPSA											"
		cQuery += " AND		BD6.BD6_CODPAD  IN ("+cCodTus+") 										"
		cQuery += " AND		BD6.BD6_SITUAC IN ('1','3') 											"
		cQuery += " AND		BD6.BD6_TIPGUI NOT IN ('03','04') 													"
		//cQuery += " AND		BD6.BD6_CODLDP <> '0002'											"
		cQuery += " AND		(BD6.BD6_FASE = '3' OR BD6.BD6_FASE = '4')							"
		cQuery += " AND		BD6.D_E_L_E_T_=' ' 														"
	
		cQuery += " INNER 	JOIN	"+RetSqlName("BCI")+"	BCI 									"
		cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'      							"
		cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE  										"
		cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP  										"
		cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG  										"
		cQuery += " AND		BCI.BCI_CODRDA = BD6.BD6_CODRDA 										"
		cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'"
		cQuery += " AND		BCI.D_E_L_E_T_ = ' ' 													"
	
		cQuery += " INNER	JOIN "+RetSqlName("BAU")+" BAU "
		cQuery += " ON 		BAU.BAU_FILIAL = '"+xFilial("BAU")+"' "
		cQuery += " AND 	BAU.BAU_CODIGO  = BD6.BD6_CODRDA "
		cQuery += " AND 	BAU.D_E_L_E_T_	= '' "
	
		cQuery += " WHERE	BR8.BR8_FILIAL = '"+xFilial("BR8")+"'									"
		cQuery += "	AND		BR8.BR8_CLASIP = 'B' 													"
		cQuery += " AND		BR8.D_E_L_E_T_ = ' ' 													"
	
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁMonta linha de resposta de acordo com a query.				  			  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	//	APls010R01( @aLinhaAux , "2-Atendimento Ambulatorial" , Iif(nI == 1,"1-Rede Propria","1-Rede Contratada/Credenciada") , cQuery )
		APls010R01( @aLinhaAux , cQuery )
	    
	
	
	EndCase               

Next nI
cLinhaAux := cEven + ";" 

For	nI := 1 To Len(aLinhaAux)

	cLinhaAux += Transform(aLinhaAux[nI],"@E 99,999,999.99") + ";"
	                      
Next nI         
                                
FWrite(nHandle,cLinhaAux+CRLF)
aLinhaAux:={}


//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁGrupo Evento: 3 - Tratamento Odontologico.					  			  Ё
//ЁTipo de Rede: 1 - Rede propria / Rede Credenciada.						  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cEven := "1.4 Tratamento odontolСgico"
For nI := 1 To 4
 	Do Case 
 	Case (nI ==1 .or. nI==2)
 	 
		cQuery := " SELECT	SUM	(BD6.BD6_VLRMAN)	AS	VALOR										"
		cQuery += " FROM	"+RetSqlName("BD6")+"	BD6												"
		cQuery += " INNER	JOIN	"+RetSqlName("BCI")+"	BCI 									"
		cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'									"
		cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE 										"
		cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP											"
		cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG 										"    
		cQuery += " AND		BCI.BCI_CODRDA = BD6.BD6_CODRDA 										"
		cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
		//cQuery += " AND	 	BCI.BCI_CODLDP = '0002' 												"
		cQuery += " AND		BCI.D_E_L_E_T_ = ' ' 													"
	
		cQuery += " INNER	JOIN "+RetSqlName("BAU")+" BAU "
		cQuery += " ON 		BAU.BAU_FILIAL = '"+xFilial("BAU")+"' "
		cQuery += " AND 	BAU.BAU_CODIGO  = BD6.BD6_CODRDA "
		cQuery += " AND 	BAU.BAU_RECPRO " + Iif(nI == 1,'!=','=') + " '1' "
		cQuery += " AND 	BAU.D_E_L_E_T_	= '' "
	
		cQuery += " INNER	JOIN "+RetSqlName("BR8")+" BR8 "
		cQuery += " ON 		BR8.BR8_FILIAL = '"+xFilial("BR8")+"' "
		cQuery += " AND 	BR8.BR8_CODPAD = BD6.BD6_CODPAD "
		cQuery += " AND 	BR8.BR8_CODPSA = BD6.BD6_CODPRO "
		cQuery += " AND 	BR8.D_E_L_E_T_	= '' "
	
		cQuery += " WHERE	BD6.BD6_FILIAL = '"+xFilial("BD6")+"'									"
		cQuery += " AND		( (BD6.BD6_DENREG <> ' ' OR BD6.BD6_FACDES <> ' ') OR (BR8.BR8_ODONTO = '1') )"
		cQuery += " AND		BD6.D_E_L_E_T_ = ' ' 													"
	
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁMonta linha de resposta de acordo com a query.				  			  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		APls010R01( @aLinhaAux , cQuery )
	
	case (nI==3)
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁGrupo Evento: 3 - Tratamento odontologico					  			  Ё
		//ЁTipo de Rede: 3 - Reembolso.												  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cQuery := " SELECT	SUM(B45.B45_VLRPAG) AS VALOR 											"
		cQuery += " FROM	"+RetSqlName("BR8")+" BR8												"
		cQuery += " INNER	JOIN "+RetSqlName("B45")+" B45 											"
		cQuery += " ON		B45.B45_FILIAL	= '"+xFilial("B45")+"' 									"
		cQuery += " AND		B45.B45_CODPAD	= BR8.BR8_CODPAD										"
		cQuery += " AND		B45.B45_CODPRO	= BR8.BR8_CODPSA										"
		cQuery += " AND		B45.B45_DATPRO	BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"' 	"
		cQuery += " AND		B45.D_E_L_E_T_	= ''													"
		
		                                         
	   	cQuery += " INNER	JOIN "+RetSqlName("BD5")+" BD5											"
		cQuery += " ON		BD5.BD5_FILIAL	= '"+xFilial("BD5")+"' 									"
		cQuery += " AND		BD5.D_E_L_E_T_	= ''											
		cQuery += " AND		BD5.BD5_CODOPE =  B45.B45_OPEMOV                                      "
		cQuery += " AND		BD5.BD5_CODLDP = B45.B45_CODLDP                                         "
		cQuery += " AND		BD5.BD5_CODPEG = B45.B45_CODPEG                                          "
		cQuery += " AND		BD5.BD5_NUMERO = B45.B45_NUMERO             
        /*/
		cQuery += " INNER	JOIN "+RetSqlName("B44")+" B44											"
		cQuery += " ON		B44.B44_FILIAL	= '"+xFilial("B44")+"' 									"
		cQuery += " AND		B44.B44_OPEMOV	= B45.B45_OPEMOV										"
		cQuery += " AND		B44.B44_ANOAUT	= B45.B45_ANOAUT										"
		cQuery += " AND		B44.B44_MESAUT	= B45.B45_MESAUT										"
		cQuery += " AND		B44.B44_NUMAUT	= B45.B45_NUMAUT										"
		cQuery += " AND		B44.B44_DTDIGI	BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"' 	"
		cQuery += " AND		B44.D_E_L_E_T_	= ''													"
		/*/
		cQuery += " WHERE	BR8.BR8_FILIAL = '"+xFilial("BR8")+"'									"
		cQuery += "	AND		BR8.BR8_ODONTO = '1' 													"
		cQuery += " AND		BR8.D_E_L_E_T_ = ' ' 													"
		cQuery += " AND BD5.BD5_GUIINT = ' '                                                         "
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁMonta linha de resposta de acordo com a query.				  			  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		APls010R01( @aLinhaAux , cQuery )
	Case (nI==4)
		cQuery := " SELECT	SUM	(BD6.BD6_VLRMAN)	AS	VALOR										"
		cQuery += " FROM	"+RetSqlName("BD6")+"	BD6												"
		cQuery += " INNER	JOIN	"+RetSqlName("BCI")+"	BCI 									"
		cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'									"
		cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE 										"
		cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP											"
		cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG 										"
		cQuery += " AND		BCI.BCI_CODRDA = BD6.BD6_CODRDA 										"
		cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
		//cQuery += " AND	 	BCI.BCI_CODLDP = '0002' 												"
		cQuery += " AND		BCI.D_E_L_E_T_ = ' ' 													"
	
		cQuery += " INNER	JOIN "+RetSqlName("BAU")+" BAU "
		cQuery += " ON 		BAU.BAU_FILIAL = '"+xFilial("BAU")+"' "
		cQuery += " AND 	BAU.BAU_CODIGO  = BD6.BD6_CODRDA "
		cQuery += " AND 	BAU.D_E_L_E_T_	= '' "
	
		cQuery += " INNER	JOIN "+RetSqlName("BR8")+" BR8 "
		cQuery += " ON 		BR8.BR8_FILIAL = '"+xFilial("BR8")+"' "
		cQuery += " AND 	BR8.BR8_CODPAD = BD6.BD6_CODPAD "
		cQuery += " AND 	BR8.BR8_CODPSA = BD6.BD6_CODPRO "
		cQuery += " AND 	BR8.D_E_L_E_T_	= '' "
	
		cQuery += " WHERE	BD6.BD6_FILIAL = '"+xFilial("BD6")+"'									"
		cQuery += " AND		( (BD6.BD6_DENREG <> ' ' OR BD6.BD6_FACDES <> ' ') OR (BR8.BR8_ODONTO = '1') )" 
		cQuery += " AND		BD6.BD6_CODPAD  IN ("+cCodTus+")  "
		cQuery += " AND		BD6.D_E_L_E_T_ = ' ' 													"
	
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁMonta linha de resposta de acordo com a query.				  			  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		APls010R01( @aLinhaAux , cQuery )
	EndCase
	
NEXT nI		      
cLinhaAux := cEven + ";" 

For	nI := 1 To Len(aLinhaAux)

	cLinhaAux += Transform(aLinhaAux[nI],"@E 99,999,999.99") + ";"
	                      
Next nI         
                                
FWrite(nHandle,cLinhaAux+CRLF)
aLinhaAux:={}


cEven := "1.5 Diagnose e terapia"

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁGrupo Evento: 4 - Diognose e Terapia.					  			  	  Ё
//ЁTipo de Rede: 1 - Rede propria / Rede Credenciada.						  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nI := 1 To 4
	Do Case
	Case (nI==1 .OR. nI==2)   
		cQuery := " SELECT	SUM	(BD6.BD6_VLRMAN)	AS	VALOR                       			  	"
		cQuery += " FROM	"+RetSqlName("BR8")+"	BR8 											"
		cQuery += " INNER	JOIN	"+RetSqlName("BD6")+"	BD6										"
		cQuery += " ON		BD6.BD6_FILIAL = '"+xFilial("BD6")+"'									"
		cQuery += " AND		BD6.BD6_CODPAD = BR8.BR8_CODPAD 										"
		cQuery += " AND		BD6.BD6_CODPRO = BR8.BR8_CODPSA											"
		cQuery += " AND		BD6.BD6_SITUAC IN ('1','3') 											"
		cQuery += " AND		BD6.BD6_TIPGUI <> '03' 													"
		cQuery += " AND		BD6.BD6_CODLDP <>'0002' 												"
		cQuery += " AND		( BD6.BD6_FASE = '3' OR BD6.BD6_FASE = '4' )							"
		cQuery += " AND		BD6.D_E_L_E_T_ = ' ' 													"
	
		cQuery += " INNER	JOIN "+RetSqlName("BCI")+"	BCI											"
		cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'									"
		cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE  										"
		cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP 										"
		cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG   
		cQuery += " AND		BCI.BCI_CODRDA = BD6.BD6_CODRDA 										"		"
		cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
		cQuery += " AND		BCI.D_E_L_E_T_ = ' '													"
	
		cQuery += " INNER	JOIN "+RetSqlName("BAU")+" BAU "
		cQuery += " ON 		BAU.BAU_FILIAL = '"+xFilial("BAU")+"' "
		cQuery += " AND 	BAU.BAU_CODIGO  = BD6.BD6_CODRDA "
		cQuery += " AND 	BAU.BAU_RECPRO " + Iif(nI == 1,'!=','=') + " '1' "
		cQuery += " AND 	BAU.D_E_L_E_T_	= '' "
	
		cQuery += " WHERE	BR8.BR8_FILIAL = '"+xFilial("BR8")+"'									"
		cQuery += " AND		BR8.D_E_L_E_T_ = ' '													"
		cQuery += " AND		BR8.BR8_CLASIP NOT IN('A1','A2','A11','A110','A111','A112','A113','A114','A115','A116','A117','A118','A119','A12','A120','A121','A122','A123','A124',									"
		cQuery += " 		'A125','A13','A14','A15','A16','A17','A18','A19','B','E','E1','E11','E12','E121','E122','E123','E124','E125','E126','E127','E13','E131','E132','E14','E141','E142','E1421','E15','E99')	"
		cQuery += " AND		BR8.BR8_CLASIP != ' ' "
	
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁMonta linha de resposta de acordo com a query.				  			  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		APls010R01( @aLinhaAux , cQuery )
	
	Case (nI == 3)
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁGrupo Evento: 4 - Diognose e Terapia.					  			  	  Ё
		//ЁTipo de Rede: 3 - Reembolso.												  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cQuery := " SELECT	SUM(B45.B45_VLRPAG) AS VALOR 											"
		cQuery += " FROM	"+RetSqlName("BR8")+" BR8												"
		cQuery += " INNER	JOIN "+RetSqlName("B45")+" B45 											"
		cQuery += " ON		B45.B45_FILIAL	= '"+xFilial("B45")+"' 									"
		cQuery += " AND		B45.B45_CODPAD	= BR8.BR8_CODPAD										"
		cQuery += " AND		B45.B45_CODPRO	= BR8.BR8_CODPSA										"
		cQuery += " AND		B45.D_E_L_E_T_	= ''													"
		cQuery += " AND		B45.B45_DATPRO	BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"' 	"
		cQuery += " AND		B45.D_E_L_E_T_	= ''													"
		                                         
	   	cQuery += " INNER	JOIN "+RetSqlName("BD5")+" BD5											"
		cQuery += " ON		BD5.BD5_FILIAL	= '"+xFilial("BD5")+"' 									"
		cQuery += " AND		BD5.D_E_L_E_T_	= ''											
		cQuery += " AND		BD5.BD5_CODOPE =  B45.B45_OPEMOV                                      "
		cQuery += " AND		BD5.BD5_CODLDP = B45.B45_CODLDP                                         "
		cQuery += " AND		BD5.BD5_CODPEG = B45.B45_CODPEG                                          "
		cQuery += " AND		BD5.BD5_NUMERO = B45.B45_NUMERO             
		/*/
		cQuery += " INNER	JOIN "+RetSqlName("B44")+" B44											"
		cQuery += " ON		B44.B44_FILIAL	= '"+xFilial("B44")+"' 									"
		cQuery += " AND		B44.B44_OPEMOV	= B45.B45_OPEMOV										"
		cQuery += " AND		B44.B44_ANOAUT	= B45.B45_ANOAUT										"
		cQuery += " AND		B44.B44_MESAUT	= B45.B45_MESAUT										"
		cQuery += " AND		B44.B44_NUMAUT	= B45.B45_NUMAUT										"
		cQuery += " AND		B44.B44_DTDIGI	BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"' 	"
		cQuery += " AND		B44.D_E_L_E_T_	= ''													"
		/*/
		cQuery += " WHERE	BR8.BR8_FILIAL = '"+xFilial("BR8")+"'"
		cQuery += " AND		BR8.BR8_CLASIP NOT IN('A1','A2','A11','A110','A111','A112','A113','A114','A115','A116','A117','A118','A119','A12','A120','A121','A122','A123','A124','A125','A13','A14','A15','A16','A17','A18','A19','B')	"
		cQuery += " AND		BR8.BR8_CLASIP != ' ' "
		cQuery += " AND		BR8.D_E_L_E_T_ = ''			"
		cQuery += " AND		BD5.BD5_GUIINT = ''			"
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁMonta linha de resposta de acordo com a query.				  			  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		APls010R01( @aLinhaAux , cQuery ) 
	Case (nI ==4)
		cQuery := " SELECT	SUM	(BD6.BD6_VLRMAN)	AS	VALOR                       			  	"
		cQuery += " FROM	"+RetSqlName("BR8")+"	BR8 											"
		cQuery += " INNER	JOIN	"+RetSqlName("BD6")+"	BD6										"
		cQuery += " ON		BD6.BD6_FILIAL = '"+xFilial("BD6")+"'									"
		cQuery += " AND		BD6.BD6_CODPAD = BR8.BR8_CODPAD 										"
		cQuery += " AND		BD6.BD6_CODPRO = BR8.BR8_CODPSA											"
		cQuery += " AND		BD6.BD6_CODPAD  IN ("+cCodTus+")                                        "
		cQuery += " AND		BD6.BD6_SITUAC IN ('1','3') 											"
		cQuery += " AND		BD6.BD6_TIPGUI NOT IN( '03','04')										"
		cQuery += " AND		BD6.BD6_CODLDP <>'0002' 												"
		cQuery += " AND		( BD6.BD6_FASE = '3' OR BD6.BD6_FASE = '4' )							"
		cQuery += " AND		BD6.D_E_L_E_T_ = ' ' 													"
	
		cQuery += " INNER	JOIN "+RetSqlName("BCI")+"	BCI											"
		cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'									"
		cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE  										"
		cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP 										"
		cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG 										"
		cQuery += " AND		BCI.BCI_CODRDA = BD6.BD6_CODRDA 										"
		cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
		cQuery += " AND		BCI.D_E_L_E_T_ = ' '													"
	
		cQuery += " INNER	JOIN "+RetSqlName("BAU")+" BAU "
		cQuery += " ON 		BAU.BAU_FILIAL = '"+xFilial("BAU")+"' "
		cQuery += " AND 	BAU.BAU_CODIGO  = BD6.BD6_CODRDA "
		cQuery += " AND 	BAU.D_E_L_E_T_	= '' "
	
		cQuery += " WHERE	BR8.BR8_FILIAL = '"+xFilial("BR8")+"'									"
		cQuery += " AND		BR8.D_E_L_E_T_ = ' '													"
		cQuery += " AND		BR8.BR8_CLASIP NOT IN('A1','A2','A11','A110','A111','A112','A113','A114','A115','A116','A117','A118','A119','A12','A120','A121','A122','A123','A124',									"
		cQuery += " 		'A125','A13','A14','A15','A16','A17','A18','A19','B','E','E1','E11','E12','E121','E122','E123','E124','E125','E126','E127','E13','E131','E132','E14','E141','E142','E1421','E15','E99')	"
		cQuery += " AND		BR8.BR8_CLASIP != ' ' "

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁMonta linha de resposta de acordo com a query.				  			  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		APls010R01( @aLinhaAux , cQuery ) 
	EndCase	
Next nI                         

cLinhaAux := cEven + ";" 

For	nI := 1 To Len(aLinhaAux)

	cLinhaAux += Transform(aLinhaAux[nI],"@E 99,999,999.99") + ";"
	                      
Next nI         
                                
FWrite(nHandle,cLinhaAux+CRLF)
aLinhaAux:={}
                          


//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁGrupo Evento: 5 - Internacao.							  			  	  Ё
//ЁTipo de Rede: 1 - Rede propria / Rede Credenciada.						  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cEven := "1.6 Internacao"

For nI := 1 To 4
	Do Case 
		Case (nI==1 .or. nI==2)
			cQuery := " SELECT	SUM(BD6.BD6_VLRMAN)	AS	VALOR 											"
			cQuery += " FROM	"+RetSqlName("BD6")+"	BD6												"
			cQuery += " INNER	JOIN	"+RetSqlName("BCI")+"	BCI										"
			cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'									"
			cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE  										"
			cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP  										"
			cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG 										"
			cQuery += " AND		BCI.BCI_CODRDA = BD6.BD6_CODRDA 										"
			cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
			cQuery += " AND		BCI.D_E_L_E_T_ = '' 													"
	
			cQuery += " INNER	JOIN "+RetSqlName("BAU")+" BAU "
			cQuery += " ON 		BAU.BAU_FILIAL = '"+xFilial("BAU")+"' "
			cQuery += " AND 	BAU.BAU_CODIGO  = BD6.BD6_CODRDA "
			cQuery += " AND 	BAU.BAU_RECPRO " + Iif(nI == 1,'!=','=') + " '1' "
			cQuery += " AND 	BAU.D_E_L_E_T_	= '' "
	
			cQuery += " WHERE	BD6.BD6_FILIAL = '"+xFilial("BD6")+"'									"
			cQuery += " AND		BD6.BD6_TIPGUI IN ('03','05','06') 													"
			cQuery += " AND		BD6.BD6_SITUAC IN ('1','3') 											"
			cQuery += " AND		BD6.BD6_CODLDP <> '0002' 												"
			cQuery += " AND		(BD6.BD6_FASE = '3' OR BD6.BD6_FASE = '4')								"
			cQuery += " AND		BD6.D_E_L_E_T_= ''														"
			
			cQuery += " UNION "
			
			cQuery += " SELECT	SUM(BD6.BD6_VLRMAN)	AS	VALOR 											"
			cQuery += " FROM	"+RetSqlName("BD6")+"	BD6												"
			cQuery += " INNER	JOIN	"+RetSqlName("BCI")+"	BCI										"
			cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'									"
			cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE  										"
			cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP  										"
			cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG 										"
			cQuery += " AND		BCI.BCI_CODRDA = BD6.BD6_CODRDA 										"
			cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
			cQuery += " AND		BCI.D_E_L_E_T_ = '' 													"
			
			cQuery += " INNER	JOIN	"+RetSqlName("BD5")+"	BD5										"
			cQuery += " ON		BD5.BD5_FILIAL = '"+xFilial("BD5")+"'									"
			cQuery += " AND		BD5.BD5_CODOPE = BD6.BD6_CODOPE  										"
			cQuery += " AND		BD5.BD5_CODLDP = BD6.BD6_CODLDP  										"
			cQuery += " AND		BD5.BD5_CODPEG = BD6.BD6_CODPEG 										"
			cQuery += " AND		BD5.BD5_NUMERO = BD6.BD6_NUMERO                                        	"
			cQuery += " AND		BD5.D_E_L_E_T_ = '' 													"
	        
	
			cQuery += " INNER	JOIN "+RetSqlName("BAU")+" BAU "
			cQuery += " ON 		BAU.BAU_FILIAL = '"+xFilial("BAU")+"' "
			cQuery += " AND 	BAU.BAU_CODIGO  = BD6.BD6_CODRDA "
			cQuery += " AND 	BAU.BAU_RECPRO " + Iif(nI == 1,'!=','=') + " '1' "
			cQuery += " AND 	BAU.D_E_L_E_T_	= '' "
	
			cQuery += " WHERE	BD6.BD6_FILIAL = '"+xFilial("BD6")+"'									"
			cQuery += " AND		BD6.BD6_SITUAC IN ('1','3') 											"
			cQuery += " AND		BD6.BD6_CODLDP <> '0002' 												"
			cQuery += " AND		(BD6.BD6_FASE = '3' OR BD6.BD6_FASE = '4')								"
			cQuery += " AND		BD5.BD5_GUIINT != ' '													"
			cQuery += " AND		BD6.D_E_L_E_T_= ''														"
			
				       
	
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁMonta linha de resposta de acordo com a query.				  			  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			APls010R01( @aLinhaAux , cQuery )       
   		Case (nI == 3)
   		
	   		cQuery := " SELECT	SUM(B45.B45_VLRPAG) AS VALOR 											"
			cQuery += " FROM	"+RetSqlName("BD5")+" BD5												"
			cQuery += " INNER	JOIN "+RetSqlName("B45")+" B45 											"
			cQuery += " ON		B45.B45_FILIAL	= '"+xFilial("B45")+"' 									"
			cQuery += " AND		B45.B45_OPEMOV = BD5.BD5_CODOPE                                         "
			cQuery += " AND		B45.B45_CODLDP = BD5.BD5_CODLDP                                         "
			cQuery += " AND		B45.B45_CODPEG = BD5.BD5_CODPEG                                         "
			cQuery += " AND		B45.B45_NUMERO = BD5.BD5_NUMERO                                         "
			cQuery += " AND		B45.D_E_L_E_T_	= ''													"
			cQuery += " AND		B45.B45_DATPRO	BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"' 	"
			cQuery += " AND		B45.D_E_L_E_T_	= ''												
			/*/
			cQuery += " INNER	JOIN "+RetSqlName("B44")+" B44											"
			cQuery += " ON		B44.B44_FILIAL	= '"+xFilial("B44")+"' 									"
			cQuery += " AND		B44.B44_OPEMOV	= B45.B45_OPEMOV										"
			cQuery += " AND		B44.B44_ANOAUT	= B45.B45_ANOAUT										"
			cQuery += " AND		B44.B44_MESAUT	= B45.B45_MESAUT										"
			cQuery += " AND		B44.B44_NUMAUT	= B45.B45_NUMAUT										"
			cQuery += " AND		B44.B44_DTDIGI	BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"' 	"
			cQuery += " AND		B44.D_E_L_E_T_	= ''													"
			/*/
			cQuery += " AND BD5.BD5_GUIINT !=' ' "
			cQuery += " AND BD5.D_E_L_E_T_ =' ' "
		
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁMonta linha de resposta de acordo com a query.				  			  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			APls010R01( @aLinhaAux , cQuery ) 
   		
   		Case (nI == 4)
   		
   		
   		
   	   		cQuery := " SELECT	SUM(BD6.BD6_VLRMAN)	AS	VALOR 											"
			cQuery += " FROM	"+RetSqlName("BD6")+"	BD6												"
			cQuery += " INNER	JOIN	"+RetSqlName("BCI")+"	BCI										"
			cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'									"
			cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE  										"
			cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP  										"
			cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG 										"
			cQuery += " AND		BCI.BCI_CODRDA = BD6.BD6_CODRDA 										"
			cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
			cQuery += " AND		BCI.D_E_L_E_T_ = '' 													"
	
			cQuery += " INNER	JOIN "+RetSqlName("BAU")+" BAU "
			cQuery += " ON 		BAU.BAU_FILIAL = '"+xFilial("BAU")+"' "
			cQuery += " AND 	BAU.BAU_CODIGO  = BD6.BD6_CODRDA "
			cQuery += " AND 	BAU.D_E_L_E_T_	= '' "
	
			cQuery += " WHERE	BD6.BD6_FILIAL = '"+xFilial("BD6")+"'									"
			cQuery += " AND		BD6.BD6_TIPGUI IN ('03','05','06') 													"
			cQuery += " AND		BD6.BD6_SITUAC IN ('1','3') 											"
			cQuery += " AND		BD6.BD6_CODLDP <> '0002' 												"
			cQuery += " AND		(BD6.BD6_FASE = '3' OR BD6.BD6_FASE = '4')								"
			cQuery += " AND		BD6.BD6_CODPAD  IN ("+cCodTus+")                                          "
			cQuery += " AND		BD6.D_E_L_E_T_= ''														"
			
			cQuery += " UNION "
			
			cQuery += " SELECT	SUM(BD6.BD6_VLRMAN)	AS	VALOR 											"
			cQuery += " FROM	"+RetSqlName("BD6")+"	BD6												"
			cQuery += " INNER	JOIN	"+RetSqlName("BCI")+"	BCI										"
			cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'									"
			cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE  										"
			cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP  										"
			cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG 										"
			cQuery += " AND		BCI.BCI_CODRDA = BD6.BD6_CODRDA 										"
			cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
			cQuery += " AND		BCI.D_E_L_E_T_ = '' 													"
			
			cQuery += " INNER	JOIN	"+RetSqlName("BD5")+"	BD5										"
			cQuery += " ON		BD5.BD5_FILIAL = '"+xFilial("BD5")+"'									"
			cQuery += " AND		BD5.BD5_CODOPE = BD6.BD6_CODOPE  										"
			cQuery += " AND		BD5.BD5_CODLDP = BD6.BD6_CODLDP  										"
			cQuery += " AND		BD5.BD5_CODPEG = BD6.BD6_CODPEG 										"
			cQuery += " AND		BD5.BD5_NUMERO = BD6.BD6_NUMERO                                        	"
			cQuery += " AND		BD5.D_E_L_E_T_ = '' 													"
	        
	
			cQuery += " INNER	JOIN "+RetSqlName("BAU")+" BAU "
			cQuery += " ON 		BAU.BAU_FILIAL = '"+xFilial("BAU")+"' "
			cQuery += " AND 	BAU.BAU_CODIGO  = BD6.BD6_CODRDA "
			cQuery += " AND 	BAU.D_E_L_E_T_	= '' "
	
			cQuery += " WHERE	BD6.BD6_FILIAL = '"+xFilial("BD6")+"'									"
			cQuery += " AND		BD6.BD6_SITUAC IN ('1','3') 											"
			cQuery += " AND		BD6.BD6_CODLDP <> '0002' 												"
			cQuery += " AND		(BD6.BD6_FASE = '3' OR BD6.BD6_FASE = '4')								"
			cQuery += " AND		BD6.BD6_CODPAD  IN ("+cCodTus+")                                      "
			cQuery += " AND		BD5.BD5_GUIINT != ' '													"
			cQuery += " AND		BD6.D_E_L_E_T_= ''														"
			
			APls010R01( @aLinhaAux , cQuery ) 
   		
   		   		
   		EndCase
   		
   			                               
   		
Next nI

cLinhaAux := cEven + ";" 

For	nI := 1 To Len(aLinhaAux)

	cLinhaAux += Transform(aLinhaAux[nI],"@E 99,999,999.99") + ";"
	                      
Next nI         
                                
FWrite(nHandle,cLinhaAux+CRLF)
aLinhaAux:={}
                          

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Linhas Totalizadoras da Questao no Arquivo. 						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


Return()

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Funcao    ЁAPls010R01╨Autor  Ё Paulo Sampaio      ╨ Data Ё 17/08/2012  ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Monta linha de resposta da Questao 01.					  ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё SigaPLS                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function APls010R01( aLinhaAux , cQuery )

Local   cAliasTrb	:= GetNextAlias()
Local 	nValorAux	:= 0

cQuery	:= ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTrb,.F.,.T.)

DBSelectArea(cAliasTrb)

If	(cAliasTrb)->(!Eof())
	While 	(cAliasTrb)->(!Eof())
		nValorAux += (cAliasTrb)->VALOR    
		(cAliasTrb)->(Dbskip())
		
	Enddo	
	
EndIf

(cAliasTrb)->(DBCloseArea())

aAdd(aLinhaAux,nValorAux)

Return()


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAPls010Q02╨Autor  ЁPedro Alves         ╨ Data Ё  08/17/12   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Monta a Questao 02.                                        ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё SigaPLS                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function	APls010Q02( nHandle , dDtIni , dDtFim )

Local 	cLinhaAux	:= ""
Local 	aLinhaAux	:= {}
Local 	nI			:= 0
Local 	nJ			:= 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Questao 02.						 										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cLinhaAux := "QuestЦo 02;" + CRLF

FWrite( nHandle , cLinhaAux )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta o cabecalho da Questao 02. 										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cLinhaAux := "2.1 Modelo de RemuneraГЦo;2.5 Valor Total" + CRLF

FWrite( nHandle , cLinhaAux )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁMonta a Query para a Questao 02.											  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

For nI:= 1 to 2

	cQuery := "SELECT 											   						   		 		"+ CRLF
	//cQuery += "				BAU.BAU_TIPPRE								AS TP_PRESTADOR		   	,		"+ CRLF
	cQuery += "				SUM(BD6.BD6_VLRMAN)							AS VALOR					"+ CRLF
	cQuery += "FROM			"+RetSqlName("BAU")+"	BAU											 		"+ CRLF
	cQuery += "INNER JOIN	"+RetSqlName("BD6")+"	BD6											 		"+ CRLF
	cQuery += "ON			BD6.BD6_CODRDA = BAU.BAU_CODIGO 									 		"+ CRLF
	cQuery += "AND			BD6.BD6_SITUAC IN ('1','3') 										 		"+ CRLF
	cQuery += "AND			(BD6.BD6_FASE = '3' OR BD6.BD6_FASE = '4')							 		"+ CRLF
	cQuery += "AND			BD6.D_E_L_E_T_ = ''													 		"+ CRLF
	cQuery += "INNER JOIN	"+RetSqlName("BCI")+"	BCI											 		"+ CRLF
	cQuery += "ON			BCI.BCI_CODOPE = BD6.BD6_CODOPE  									 		"+ CRLF
	cQuery += "AND			BCI.BCI_CODLDP = BD6.BD6_CODLDP										 		"+ CRLF
	cQuery += "AND			BCI.BCI_CODPEG = BD6.BD6_CODPEG  									 		"+ CRLF
	cQuery += "AND		    BCI.BCI_CODRDA = BD6.BD6_CODRDA 					     					"+ CRLF
	cQuery += "AND			BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'		"+ CRLF
	cQuery += "AND			BCI.D_E_L_E_T_ = ''															"+ CRLF
	cQuery += "WHERE		BAU.D_E_L_E_T_ = ''															"+ CRLF
	cQuery += " AND 	BAU.BAU_TIPPRE " + Iif(nI == 1,'!=','=') + " 'OPE' "
	//cQuery += "GROUP BY BAU.BAU_TIPPRE "+ CRLF
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁMonta linha de resposta de acordo com a query.				  			  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   //	APls010R02( @aLinhaAux ,cQuery )
	APls010R01( @aLinhaAux , cQuery ) 
	cEven := Iif(nI == 1, "2.2 Remun. por procedimento assistencial ao prestador de serviГos de saude","2.3 Remun. por procedimento assistencial a operadora")
	cLinhaAux := cEven + ";" 

	For	nJ := 1 To Len(aLinhaAux)

		cLinhaAux += Transform(aLinhaAux[nJ],"@E 99,999,999.99") + ";"
	                      
	Next nJ
                                
	FWrite(nHandle,cLinhaAux+CRLF)
	aLinhaAux:={}
	
Next nI  
//reembolso
cQuery := " SELECT	SUM(B45.B45_VLRPAG) AS VALOR 											"
cQuery += " FROM	"+RetSqlName("BD5")+" BD5												"
cQuery += " INNER	JOIN "+RetSqlName("B45")+" B45 											"
cQuery += " ON		B45.B45_FILIAL	= '"+xFilial("B45")+"' 									"
cQuery += " AND		B45.B45_OPEMOV = BD5.BD5_CODOPE                                         "
cQuery += " AND		B45.B45_CODLDP = BD5.BD5_CODLDP                                         "
cQuery += " AND		B45.B45_CODPEG = BD5.BD5_CODPEG                                         "
cQuery += " AND		B45.B45_NUMERO = BD5.BD5_NUMERO                                         "
cQuery += " AND		B45.D_E_L_E_T_	= ''													"
cQuery += " AND		B45.B45_DATPRO	BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"' 	"
cQuery += " AND		B45.D_E_L_E_T_	= ''															
/*/
cQuery += " INNER	JOIN "+RetSqlName("B44")+" B44											"
cQuery += " ON		B44.B44_FILIAL	= '"+xFilial("B44")+"' 									"
cQuery += " AND		B44.B44_OPEMOV	= B45.B45_OPEMOV										"
cQuery += " AND		B44.B44_ANOAUT	= B45.B45_ANOAUT										"
cQuery += " AND		B44.B44_MESAUT	= B45.B45_MESAUT										"
cQuery += " AND		B44.B44_NUMAUT	= B45.B45_NUMAUT										"
cQuery += " AND		B44.B44_DTDIGI	BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"' 	"
cQuery += " AND		B44.D_E_L_E_T_	= ''													"
cQuery += " AND BD5.D_E_L_E_T_ =' ' "
/*/
APls010R01( @aLinhaAux , cQuery ) 
                                               

cEven := "2.4 Demais modelos de Remun. ao prestador de serviГos de saЗde, a operadoras ou reembolso ao beneficiario"
cLinhaAux := cEven + ";" 

For	nJ := 1 To Len(aLinhaAux)

	cLinhaAux += Transform(aLinhaAux[nJ],"@E 99,999,999.99") + ";"
	                      
Next nJ
                                
FWrite(nHandle,cLinhaAux+CRLF)
aLinhaAux:={}
	
/*/
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Linhas Totalizadoras da Questao no Arquivo. 						  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For	nI := 1 To Len(aLinhaAux)

		cLinhaAux := aLinhaAux[nI][01]	+";" // 01 Tipo de Prestador, se (J)Juridico  = 2, se (F)Fisica = 1
		//cLinhaAux += aLinhaAux[nI][02]									+";" // 02 Codigo de Indentificacao
		//cLinhaAux += aLinhaAux[nI][03]									+";" // 03 Codigo do Municipio
		//cLinhaAux += aLinhaAux[nI][04] 									+";" // 04 //Falta terminar esse Case
		//cLinhaAux += aLinhaAux[nI][05]									+";" // 05 Quantidade de Guias
		//cLinhaAux += aLinhaAux[nI][06]									+";" // 06 Quantidade de Itens
		//cLinhaAux += aLinhaAux[nI][07]									+";" // 07 Valor
		//cLinhaAux += Transform((aLinhaAux[nI][08]),"@! 999999999") +";" // 08 Quantidade de Guias
	 	//cLinhaAux += Transform((aLinhaAux[nI][09]),"@! 999999999") +";" // 09 Quantidade de Itens
	 	cLinhaAux += Transform((aLinhaAux[nI][10]),"@E 99,999,999.99")	+";" // 10 Valor Total
		//cLinhaAux += aLinhaAux[nI][11]									+";" // 11 Versao TISS

		FWrite(nHandle,cLinhaAux+CRLF)

Next nI
/*/

Return()

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAPls010R02╨Autor  ЁPedro Alves         ╨ Data Ё  08/17/12   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Monta linha de resposta da Questao 02.                     ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё SigaPLS                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function	APls010R02( aLinhaAux ,cQuery )

Local   cAliasTrb		:= GetNextAlias()
Local	cTpPrestador	:= ""
Local	cCodIdent		:= ""
Local	cCodMun			:= ""
Local	cTpGuia			:= ""
Local	nQtdGuia		:= 0
Local	nQtdItem		:= 0
Local	nValor			:= 0
Local   nQtTotalGuia	:= 0
Local   nQtTotalItem	:= 0
Local	nValTotal		:= 0
Local	cVersaoTiss		:= ""

cQuery := ChangeQuery(cQuery)

DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTrb,.F.,.T.)

DBSelectArea(cAliasTrb)

While (cAliasTrb)->(!Eof())            
                                      
	nValorAux += (cAliasTrb)->VALOR  
/*/
aAdd(aLinhaAux,{	cTpPrestador 	:= (cAliasTrb)->TP_PRESTADOR 			,; // 01 Tipo de Prestador, se (J)Juridico  = 2, se (F)Fisica = 1
			 		"",;//cCodIdent		:= (cAliasTrb)->CODIGO_IDENTIFICACAO	,; // 02 Codigo de Indentificacao
	 				"",;//cCodMun			:= (cAliasTrb)->CODIGO_MUNICIPIO		,; // 03 Codigo do Municipio
    				"",;//cTpGuia			:= (cAliasTrb)->TIPO_GUIA 				,; // 04 //Falta terminar esse Case
 					"",;//nQtdGuia		:= (cAliasTrb)->QTD_GUIAS	    		,; // 05 Quantidade de Guias
 					"",;//nQtdItem		:= (cAliasTrb)->QTD_ITENS				,; // 06 Quantidade de Itens
 					"",;//nValor			:= (cAliasTrb)->VALOR					,; // 07 Valor
 	 				"",;//nQtTotalGuia	:= (cAliasTrb)->QTD_GUIAS_TOTAL			,; // 08 Quantidade de Guias
 	 				"",;//nQtTotalItem	:= (cAliasTrb)->QTD_ITENS_TOTAL			,; // 09 Quantidade de Itens
 	 				nValTotal		:= (cAliasTrb)->VALOR_TOTAL	   			,; // 10 Valor Total
 					""})//cVersaoTiss		:= (cAliasTrb)->VERSAO_TISS				}) // 11 Versao TISS
/*/

					(cAliasTrb)->(DBSkip())
EndDo

(cAliasTrb)->(DBCloseArea())

Return()


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAPls010Q03╨Autor  ЁPedro Alves         ╨ Data Ё  08/17/12   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Monta a Questao 03.                                        ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё SigaPLS                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function APls010Q03( nHandle , dDtIni , dDtFim )

Local 	cLinhaAux	:= ""
Local 	aLinhaAux	:= {}
Local 	nI			:= 0

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁQuestao 03.          							 						  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cLinhaAux := "QuestЦo 03;"+ CRLF

FWrite( nHandle , cLinhaAux )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta o cabecalho da Questao 03. 										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cLinhaAux := "Grupo Evento;Metodo Elegibilidade;Quantidade Total;"+ CRLF

FWrite( nHandle , cLinhaAux )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁGeracao das Queries para a Questao 03.                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁGrupo Evento		   : 1 - Consulta							  			  Ё
//ЁMetodo Elegibilidade: X - ''		  										  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cQuery := " SELECT	COUNT (DISTINCT(BD6.BD6_CODRDA))  AS QUANTIDADE_TOTAL					"
cQuery += " FROM	"+RetSqlName("BR8")+"	BR8 											"
cQuery += " INNER	JOIN	"+RetSqlName("BD6")+" BD6										"
cQuery += " ON		BD6.BD6_FILIAL = '"+xFilial("BD6")+"'									"
cQuery += " AND		BD6.BD6_CODPAD = BR8.BR8_CODPAD 										"
cQuery += " AND		BD6.BD6_CODPRO = BR8.BR8_CODPSA											"
cQuery += " AND		BD6.BD6_SITUAC IN ('1','3') 											"
cQuery += " AND		BD6.BD6_TIPGUI <> '03' 													"
cQuery += " AND		BD6.BD6_CODLDP <> '0002'												"
cQuery += " AND		(BD6.BD6_FASE = '3' OR BD6.BD6_FASE = '4')								"
cQuery += " AND		BD6.D_E_L_E_T_= '' 														"

cQuery += " INNER	JOIN	"+RetSqlName("BCI")+"	BCI										"
cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'									"
cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE 										"
cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP 										"
cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG  										"
cQuery += " AND	    BCI.BCI_CODRDA = BD6.BD6_CODRDA 					     					"
cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
cQuery += " AND		BCI.D_E_L_E_T_= ''														"

cQuery += " WHERE	BR8.BR8_FILIAL = '"+xFilial("BR8")+"'"
cQuery += " AND		BR8.BR8_CLASIP IN('A1','A2','A11','A110','A111','A112','A113','A114','A115','A116','A117','A118','A119','A12','A120','A121','A122','A123','A124','A125','A13','A14','A15','A16','A17','A18','A19')"
cQuery += " AND		BR8.D_E_L_E_T_ = '' 													"

APls010R03( @aLinhaAux , "1-Consulta" , "X-A Definir" , cQuery )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁGrupo Evento		   : 2 - Atendimento Ambulatorial			  			  Ё
//ЁMetodo Elegibilidade: X - A Definir 										  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cQuery := " SELECT	COUNT (DISTINCT(BD6_CODRDA)) AS QUANTIDADE_TOTAL						"
cQuery += " FROM	"+RetSqlName("BR8")+"	BR8 											"
cQuery += " INNER 	JOIN	"+RetSqlName("BD6")+"	BD6										"
cQuery += " ON		BD6.BD6_FILIAL = '"+xFilial("BD6")+"' 									"
cQuery += "	AND		BD6.BD6_CODPAD = BR8.BR8_CODPAD 										"
cQuery += " AND		BD6.BD6_CODPRO = BR8.BR8_CODPSA											"
cQuery += " AND		BD6.BD6_SITUAC IN ('1','3') 											"
cQuery += " AND		BD6.BD6_TIPGUI <> '03' 													"
cQuery += " AND		BD6.BD6_CODLDP <> '0002'												"
cQuery += " AND		(BD6.BD6_FASE = '3' OR BD6.BD6_FASE = '4')								"
cQuery += " AND		BD6.D_E_L_E_T_=' ' 														"

cQuery += " INNER 	JOIN	"+RetSqlName("BCI")+"	BCI 									"
cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'      								"
cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE  										"
cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP  										"
cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG  										"
cQuery += " AND	    BCI.BCI_CODRDA = BD6.BD6_CODRDA 					     				"
cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
cQuery += " AND		BCI.D_E_L_E_T_ = ' ' 													"

cQuery += " WHERE	BR8.BR8_FILIAL = '"+xFilial("BR8")+"'									"
cQuery += "	AND		BR8.BR8_CLASIP = 'B' 													"
cQuery += " AND		BR8.D_E_L_E_T_ = ' ' 													"


APls010R03( @aLinhaAux , "2-Atendimento Ambulatorial" , "X-A Definir" , cQuery )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁGrupo Evento		   : 3 - Odontologico						  			  Ё
//ЁMetodo Elegibilidade: X - A Definir 										  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cQuery := " SELECT	COUNT (DISTINCT(BD6_CODRDA)) AS QUANTIDADE_TOTAL						"
cQuery += " FROM	"+RetSqlName("BD6")+"	BD6												"
cQuery += " INNER	JOIN	"+RetSqlName("BCI")+"	BCI 									"
cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'									"
cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE 										"
cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP											"
cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG 										"
cQuery +=  "AND	    BCI.BCI_CODRDA = BD6.BD6_CODRDA 					     				"
cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
//cQuery += " AND	 	BCI.BCI_CODLDP = '0002' 												"
cQuery += " AND		BCI.D_E_L_E_T_ = ' ' 													"
cQuery += " INNER JOIN	"+RetSqlName("BR8")+" BR8 "
cQuery += " ON BR8.BR8_FILIAL = '" +xFilial("BR8")+ "' "
cQuery += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
cQuery += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
cQuery += " AND BR8.D_E_L_E_T_ <> '*' "

cQuery += " WHERE	BD6.BD6_FILIAL = '"+xFilial("BD6")+"'									"
cQuery += " AND		( (BD6.BD6_DENREG <> ' ' OR BD6.BD6_FACDES <> ' ') OR (BR8.BR8_ODONTO = '1') )	"
cQuery += " AND		BD6.D_E_L_E_T_ = ' ' 													"

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁMonta linha de resposta de acordo com a query.				  			  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
APls010R03( @aLinhaAux , "3-Odontologico" , "X-A Definir" , cQuery )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁGrupo Evento		   : 4 - Diagnose e Terapia					  			  Ё
//ЁMetodo Elegibilidade: X - A Definir 										  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cQuery := " SELECT	COUNT (DISTINCT(BD6_CODRDA)) AS QUANTIDADE_TOTAL						"
cQuery += " FROM	"+RetSqlName("BR8")+"	BR8 											"
cQuery += " INNER	JOIN	"+RetSqlName("BD6")+"	BD6										"
cQuery += " ON		BD6.BD6_FILIAL = '"+xFilial("BD6")+"'									"
cQuery += " AND		BD6.BD6_CODPAD = BR8.BR8_CODPAD 										"
cQuery += " AND		BD6.BD6_CODPRO = BR8.BR8_CODPSA											"
cQuery += " AND		BD6.BD6_SITUAC IN ('1','3') 											"
cQuery += " AND		BD6.BD6_TIPGUI <> '03' 													"
cQuery += " AND		BD6.BD6_CODLDP <>'0002' 												"
cQuery += " AND		( BD6.BD6_FASE = '3' OR BD6.BD6_FASE = '4' )							"
cQuery += " AND		BD6.D_E_L_E_T_ = ' ' 													"

cQuery += " INNER	JOIN "+RetSqlName("BCI")+"	BCI											"
cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'									"
cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE  										"
cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP 										"
cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG 										"
cQuery += " AND	    BCI.BCI_CODRDA = BD6.BD6_CODRDA 					     				"
cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
cQuery += " AND		BCI.D_E_L_E_T_ = ' '													"

cQuery += " WHERE	BR8.BR8_FILIAL = '"+xFilial("BR8")+"'									"
cQuery += " AND		BR8.D_E_L_E_T_ = ' '													"
cQuery += " AND		BR8.BR8_CLASIP NOT IN('A1','A2','A11','A110','A111','A112','A113','A114','A115','A116','A117','A118','A119','A12','A120','A121','A122','A123','A124',									"
cQuery += " 		'A125','A13','A14','A15','A16','A17','A18','A19','B','E','E1','E11','E12','E121','E122','E123','E124','E125','E126','E127','E13','E131','E132','E14','E141','E142','E1421','E15','E99')	"

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁMonta linha de resposta de acordo com a query.				  			  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
APls010R03( @aLinhaAux , "4-Diagnose e Terapia" , "X-A Definir" , cQuery )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁGrupo Evento		   : 5 - Internacao						  			  	  Ё
//ЁMetodo Elegibilidade: X - A Definir 										  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cQuery := " SELECT	COUNT	(DISTINCT(BD6_CODRDA))	AS	QUANTIDADE_TOTAL					"
cQuery += " FROM	"+RetSqlName("BD6")+"	BD6												"
cQuery += " INNER	JOIN	"+RetSqlName("BCI")+"	BCI										"
cQuery += " ON		BCI.BCI_FILIAL = '"+xFilial("BCI")+"'									"
cQuery += " AND		BCI.BCI_CODOPE = BD6.BD6_CODOPE  										"
cQuery += " AND		BCI.BCI_CODLDP = BD6.BD6_CODLDP  										"
cQuery += " AND		BCI.BCI_CODPEG = BD6.BD6_CODPEG 										"
cQuery += " AND	    BCI.BCI_CODRDA = BD6.BD6_CODRDA 					     				"
cQuery += " AND		BCI.BCI_DATREC BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"'	"
cQuery += " AND		BCI.D_E_L_E_T_ = '' "

cQuery += " WHERE	BD6.BD6_FILIAL = '"+xFilial("BD6")+"'									"
cQuery += " AND		BD6.BD6_TIPGUI = '03' 													"
cQuery += " AND		BD6.BD6_SITUAC IN ('1','3') 											"
cQuery += " AND		BD6.BD6_CODLDP <> '0002' 												"
cQuery += " AND		(BD6.BD6_FASE = '3' OR BD6.BD6_FASE = '4')								"
cQuery += " AND		BD6.D_E_L_E_T_= ''														"

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁMonta linha de resposta de acordo com a query.				  			  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
APls010R03( @aLinhaAux , "5-Internacao" , "X-A Definir" , cQuery )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Linhas Totalizadoras da Questao no Arquivo. 						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For	nI := 1 To Len(aLinhaAux)

		cLinhaAux := aLinhaAux[nI][01] 									+";" // 01 Grupo Evento
		cLinhaAux += aLinhaAux[nI][02] 									+";" // 02 Tipo de Elegibilidade
		cLinhaAux += Transform(aLinhaAux[nI][03],"@E 99999999")		+";" // 03 Quantidade Total

		FWrite(nHandle,cLinhaAux+CRLF)

Next nI

Return()

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAPls010R03╨Autor  ЁPedro Alves         ╨ Data Ё  08/17/12   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Monta linha de resposta da Questao 03.                     ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё SigaPLS                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function	APls010R03( aLinhaAux , cGrpEvento , cTipoEleg , cQuery )

Local cAliasTrb	:= GetNextAlias()
Local cQtdTotal	:= ""

cQuery := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTrb,.F.,.T.)

DBSelectArea(cAliasTrb)

If	(cAliasTrb)->(!Eof())
	cQtdTotal := (cAliasTrb)->QUANTIDADE_TOTAL
EndIf

(cAliasTrb)->(DBCloseArea())

aAdd( aLinhaAux , { cGrpEvento , cTipoEleg , cQtdTotal } )

Return()

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAPls010Vld╨Autor  ЁPedro Alves         ╨ Data Ё  08/18/12   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Validacao do Finish do Wizard.                             ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё TOTVS			.                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function APls010Vld( dDtIni , dDtFim , cDirDes )

Local 	aArea		:= GetArea()
Local 	lRet		:= .T.

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁValida o segundo Wizard	                          					   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Do Case

	   	Case Empty(dDtIni) .And. Empty(dDtFim) .And. Empty(cDirDes)

				ApMsgStop( "и preciso preencher os parБmetros para prosseguir!" , "Radar TISS" )
				lRet := .F.

		Case Empty(dDtIni)

				ApMsgStop( "Informe uma Data Inicial para prosseguir!" , "Radar TISS" )
				lRet := .F.

		Case Empty(dDtFim)

				ApMsgStop( "Informe uma Data Final para prosseguir!" , "Radar TISS" )
				lRet := .F.

		Case Empty(cDirDes)

				ApMsgStop( "Informe um DiretСrio VАlido para prosseguir!" , "Radar TISS" )
				lRet := .F.
	   /*/			
		Case Empty(cCodTUSS)

				ApMsgStop( "Informe um DiretСrio VАlido para prosseguir!" , "Radar TISS" )
				lRet := .F.
        /*/
		Case ( (dDtIni) > (dDtFim) )

				ApMsgStop( "A Data Inicial deve ser Anterior Ю Data Final!" , "Radar TISS" )
	  			lRet := .F.

EndCase

RestArea(aArea)

Return(lRet)