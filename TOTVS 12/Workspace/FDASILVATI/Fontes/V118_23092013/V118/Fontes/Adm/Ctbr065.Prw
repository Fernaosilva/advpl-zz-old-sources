/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³  DATA  ³ BOPS ³Program.³					ALTERACAO 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³        ³      ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#INCLUDE "CTBR065.CH"
#Include "PROTHEUS.CH"

// 17/08/2009 -- Filial com mais de 2 caracteres

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CTBR065    ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 21.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio do Cadastro de Plano Gerencial                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACTB                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ctbr065()

If FindFunction( "TRepInUse" ) .And. TRepInUse() 
	CTBR065R4()
Else
	Return CTBR065R3()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR065R4 ³ Autor³ Daniel Sakavicius		³ Data ³ 26/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio do Cadastro de Plano Gerencial - R4   			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR065R4												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBR065R4()         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := ReportDef()      

If valtype( oReport ) == 'O'

	If ! Empty( oReport:uParam )
		Pergunte( oReport:uParam, .F. )
	EndIf	

	oReport:PrintDialog()      
Endif

oReport := nil

Return                                


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Daniel Sakavicius		³ Data ³ 26/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Esta funcao tem como objetivo definir as secoes, celulas,   ³±±
±±³          ³totalizadores do relatorio que poderao ser configurados     ³±±
±±³          ³pelo relatorio.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef() 
Local oReport   
Local cReport		:= "CTR065"
Local cTitulo		:= STR0003				   			// "Listagem da Visäo Gerencial"
Local cDesc			:= STR0001					  		// "Este programa ira emitir o Cadastro de Plano Gerencial."
Local cPerg	   		:= "CTR065"			  
Local cDescE		:= "cDescE"
Local nQtEnt		:= If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4)
Local nX
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//"Este programa tem o objetivo de emitir o Cadastro de Itens Classe de Valor "
//"Sera impresso de acordo com os parametros solicitados pelo"
//"usuario"
oReport	:= TReport():New( cReport,cTitulo,cPerg, { |oReport| ReportPrint( oReport ) }, cDesc ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1  := TRSection():New( oReport, cTitulo, {"CTS"},, .F., .F. )        

TRCell():New( oSection1, "CTS_CODPLA"  , "CTS",Substr(STR0004,1,5)/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_ORDEM"   , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_LINHA"   , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_CONTAG"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_CTASUP"  , "CTS",Substr(STR0004,45,18)/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_DESCCG"  , "CTS",Substr(STR0004,66,10)/*Titulo*/,/*Picture*/,20/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_NORMAL"  , "CTS",Substr(STR0004,87,6)/*Titulo*/,/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_CLASSE"  , "CTS",Substr(STR0004,94,6)/*Titulo*/,/*Picture*/,9/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_CT1INI"  , "CTS",/*Titulo*/,/*Picture*/,9/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_CT1FIM"  , "CTS",/*Titulo*/,/*Picture*/,9/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_CTTINI"  , "CTS",/*Titulo*/,/*Picture*/,9/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_CTTFIM"  , "CTS",/*Titulo*/,/*Picture*/,9/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_IDENT"   , "CTS",/*Titulo*/,/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_CTDINI"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_CTDFIM"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_CTHINI"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_CTHFIM"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)

TRCell():New( oSection1, "CTS_E05INI"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_E05FIM"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_E06INI"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_E06FIM"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_E07INI"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_E07FIM"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_E08INI"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_E08FIM"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_E09INI"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_E09FIM"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)

TRCell():New( oSection1, "CTS_TPSALD"  , "CTS",Substr(STR0004,204,4)/*Titulo*/,/*Picture*/,4/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CTS_FORMUL"  , "CTS",/*Titulo*/,/*Picture*/,12/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)

oReport:SetLandScape(.T.)
oReport:DisableOrientation()

For nX := 5 to 9
	If nQtEnt<nX
		oSection1:Cell("CTS_E"+StrZero(nX,2)+"INI"):Disable()
		oSection1:Cell("CTS_E"+StrZero(nX,2)+"FIM"):Disable()
	EndIf
Next nX

//oSection2  := TRSection():New( oSection1, cTitulo, {"CTS"},, .F., .F. )        
//TRCell():New( oSection2, "CTS_CODPLA"  , "CTS",Substr(STR0004,1,5)/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
//TRCell():New( oSection2, "CTS_ORDEM"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
//TRCell():New( oSection2, "CTS_LINHA"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
//TRCell():New( oSection2, "CTS_CONTAG"  , "CTS",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
//TRCell():New( oSection2, "CTS_CTASUP"  , "CTS",Substr(STR0004,45,18)/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
//TRCell():New( oSection2, "CTS_DESCCG"  , "CTS",Substr(STR0004,66,10)/*Titulo*/,/*Picture*/,20/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
//TRCell():New( oSection2, "CTS_NORMAL"  , "CTS",Substr(STR0004,87,6)/*Titulo*/,/*Picture*/,8/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
//TRCell():New( oSection2, "CTS_CLASSE"  , "CTS",Substr(STR0004,94,6)/*Titulo*/,/*Picture*/,10/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)

//Plano      Ordem Linha Entidade Gerencial   Entidade Superior    Descricao            Normal Classe    Conta Inicial        Conta Final                                                    Identificador   Sld. Formula

/*Oculta as celulas para nao sair na impressao
oSection2:Cell("CTS_CODPLA"):Hide()
oSection2:Cell("CTS_ORDEM"):Hide()
oSection2:Cell("CTS_LINHA"):Hide() 
oSection2:Cell("CTS_CONTAG"):Hide()
oSection2:Cell("CTS_CTASUP"):Hide()
oSection2:Cell("CTS_DESCCG"):Hide()
oSection2:Cell("CTS_NORMAL"):Hide()
oSection2:Cell("CTS_CLASSE"):Hide()


//Nao imprime o cabeçalho da secao 2
oSection2:SetHeaderSection(.F.)
*/
Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³ Daniel Sakavicius	³ Data ³ 26/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime o relatorio definido pelo usuario de acordo com as  ³±±
±±³          ³secoes/celulas criadas na funcao ReportDef definida acima.  ³±±
±±³          ³Nesta funcao deve ser criada a query das secoes se SQL ou   ³±±
±±³          ³definido o relacionamento e filtros das tabelas em CodeBase.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportPrint(oReport)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³EXPO1: Objeto do relatório                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint( oReport )  
Local oSection1 	:= oReport:Section(1) 
//Local oSection2 	:= oReport:Section(1)
//Local aIdent  	:= CTBCBOX("CTS_IDENT")
//Local lCusto  	:= CtbMovSaldo("CTT")
//Local lItem	  	:= CtbMovSaldo("CTD")
//Local lCLVL	  	:= CtbMovSaldo("CTH")
Local cFilter	:= ""

#IFDEF TOP
	Local cCampoC	:= ""
	Local cWhere	:= ""
	Local cChave 	:= ""
	Local cQuery	:= "CTS"     
#ENDIF	


/*Cria segunda linha do Cabec - Tratamento da quebra de linhas para o mesmo registro sera feito pelo objeto
If lItem .And. ! lClVl
	oSection1:Cell("CTS_CT1INI"):SetTitle(Substr(STR0004,104,14) + CRLF + Padr(AllTrim(CtbSayApro("CTD")) + STR0008, 20)) 
	oSection1:Cell("CTS_CT1FIM"):SetTitle(Substr(STR0004,125,14) + CRLF + Padr(AllTrim(CtbSayApro("CTD")) + STR0009, 20))
ElseIf ! lItem .And. lClVl
	oSection1:Cell("CTS_CT1INI"):SetTitle(Substr(STR0004,104,14) + CRLF + Padr(AllTrim(CtbSayApro("CTH")) + STR0008, 20)) 
	oSection1:Cell("CTS_CT1FIM"):SetTitle(Substr(STR0004,125,14) + CRLF + Padr(AllTrim(CtbSayApro("CTH")) + STR0009, 20))
ElseIf lItem .And. lClVl				
	oSection1:Cell("CTS_CT1INI"):SetTitle(Substr(STR0004,104,14) + CRLF + Padr(AllTrim(CtbSayApro("CTH")) + STR0008, 20)) 	
	oSection1:Cell("CTS_CT1FIM"):SetTitle(Substr(STR0004,125,14) + CRLF + Padr(AllTrim(CtbSayApro("CTH")) + STR0009, 20))
	oSection1:Cell("CTS_CTTINI"):SetTitle("C Custo Inicial " + CRLF + Padr(AllTrim(CtbSayApro("CTD")) + STR0008, 20)) 
	oSection1:Cell("CTS_CTTFIM"):SetTitle("C Custo Final " + CRLF + Padr(AllTrim(CtbSayApro("CTD")) + STR0009, 20))
Endif
*/
  
dbSelectArea("CTS")
dbSetOrder(1)

cChave := CTS->(IndexKey())


#IFDEF TOP 
	If TcSrvType() != "AS/400"

		cQuery	:= " SELECT * "
		cQuery	+= " FROM " + RetSqlName( "CTS" )
		cQuery	+= " WHERE CTS_FILIAL = '" + xFilial("CTS") + "' AND "
		cQuery	+= " CTS_CODPLA >= '" + mv_par01 + "' AND "
		cQuery	+= " CTS_CODPLA <= '" + mv_par02 + "' AND "		
		cQuery	+= " CTS_ORDEM  >= '" + mv_par03 + "' AND " 
		cQuery	+= " CTS_ORDEM  <= '" + mv_par04 + "' AND " 
		cQuery	+= " CTS_CONTAG >= '" + mv_par05 + "' AND "
		cQuery	+= " CTS_CONTAG <= '" + mv_par06 + "' AND "

		If mv_par07 == 1 
			cQuery += " CTS_CLASSE = '1' AND "
		ElseIf mv_par07 == 2 
			cQuery	+= " CTS_CLASSE = '2' AND " 
		EndIf

		cQuery	+= " D_E_L_E_T_ = ' '"

		cQuery := ChangeQuery(cQuery)		   
		
		If ( Select ( "CTS" ) <> 0 )
			dbSelectArea ( "CTS" )
			dbCloseArea()
		Endif

  		dbUseArea( .T. , "TOPCONN" , TcGenQry( , , cQuery ) , 'CTS' , .T. , .F. )		
  		
  		dbSelectArea( "CTS" )
		dbGotop()
	Else
#ENDIF 
		cFilter := "CTS->CTS_CODPLA  >= '"+mv_par01+"' .and. "
		cFilter += "CTS->CTS_CODPLA  <= '"+mv_par02+"' .and. "
		cFilter += "CTS->CTS_ORDEM   >= '"+mv_par03+"' .and. "
		cFilter += "CTS->CTS_ORDEM   <= '"+mv_par04+"' .and. "
		cFilter += "CTS->CTS_CONTAG  >= '"+mv_par05+"' .and. "
		cFilter += "CTS->CTS_CONTAGC <= '"+mv_par06+"'"                                    

		If mv_par07 == 1 
			cFilter += " .and. CTS->CTS_CLASSE = '1' "

		ElseIf mv_par07 == 2 
			cFilter	+= " .and. CTS->CTS_CLASSE = '2' " 
		EndIf	
		
		oSection1:SetFilter( cFilter )                 
#IFDEF TOP 
	EndIf
#ENDIF    	

oSection1:SetTotalInLine(.F.)
oSection1:SetLineBreak(.T.)
oSection1:Print()

oReport:SetMeter( RecCount() )

dbCloseArea("CTS")

Return

/*
-------------------------------------------------------- RELEASE 3 -------------------------------------------------------------
*/
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CTBR065    ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 21.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio do Cadastro de Plano Gerencial                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACTB                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ctbr065R3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

LOCAL cString 	:= "CTS"
LOCAL cDesc1    := STR0001 // "Este programa ira emitir o cadastro de Plano Gerencial."
LOCAL cDesc2    := STR0002 // ""
LOCAL cDesc3    := ""
LOCAL wnrel

PRIVATE aReturn  := { STR0006, 1,STR0007, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
PRIVATE aLinha   := { }
PRIVATE cPerg    := "CTR065"
PRIVATE nomeprog := "CTBR065"
PRIVATE nLastKey := 0
PRIVATE tamanho  := "G"

PRIVATE titulo  := STR0003 // "Listagem do Plano Gerencial"
PRIVATE cabec1
PRIVATE cabec2
PRIVATE cabec3
PRIVATE nTamanho

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros       					³
//³ mv_par01            Codigo Plano De        					³
//³ mv_par02            Codigo Plano Ate       					³
//³ mv_par03            Ordem De               					³
//³ mv_par04            Ordem Ate              					³
//³ mv_par05            Entidade De            					³
//³ mv_par06            Entidade Ate           					³
//³ mv_par07            Imprime = Sinteticas/Analiticas/Ambas	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(cPerg,.F.)

wnrel := NomeProg
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)
//wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)
If nLastKey == 27
	Return
End

SetDefault( aReturn,cString )

nTamanho:=IIf(aReturn[4]==1,15,18)
If nLastKey == 27
   Return
Endif

RptStatus({|lEnd| Ctr065Imp(@lEnd,wnRel,cString,Titulo)})

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Ctr065Imp³ Autor ³ Wagner Mobile Costa   ³ Data ³ 21/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o relatorio do cadastro de plano gerencial         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctr065IMP(lEnd,wnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Ctr065Imp(lEnd,wnRel,cString,Titulo)

LOCAL CbTxt
LOCAL cbCont
Local aNormal 	:= CTBCBOX("CTS_NORMAL"), aClasse := CTBCBOX("CTS_CLASSE")
Local aIdent  	:= CTBCBOX("CTS_IDENT")
Local lCusto  	:= CtbMovSaldo("CTT")
Local lItem	  	:= CtbMovSaldo("CTD")
Local lCLVL	  	:= CtbMovSaldo("CTH")
Local cPlano	:= Space(3)
#IFDEF TOP
	Local cQuery	:= ""     
#ENDIF	

Local bCondicao	:= {||.T.}

Local lNegrito		:= .F.
Local lTotal		:= .F.
Local lSeparador	:= .F.
Local lTraco    	:= .F.
Local nQtEnt		:= If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4)
Local nX
Local cDsc
Local nCol

#DEFINE COL_PLANO 		001
#DEFINE COL_ORDEM		006
#DEFINE COL_LINHA		019
#DEFINE COL_ENTIDADEG	023
#DEFINE COL_ENTIDADES	044
#DEFINE COL_DESCRICAO	065
#DEFINE COL_NORMAL    	086
#DEFINE COL_CLASSE   	093
#DEFINE COL_COL1I		103
#DEFINE COL_COL1F		124
#DEFINE COL_COL2I		145
#DEFINE COL_COL2F		166
#DEFINE COL_IDENTIFI	187
#DEFINE COL_SALDO		205
#DEFINE COL_FORMULA		208
#DEFINE COL_COL1BI		001
#DEFINE COL_COL1BF		022
#DEFINE COL_COL2BI		043
#DEFINE COL_COL2BF		064

/*
Plano      Ordem Linha Entidade Gerencial   Entidade Superior    Descricao            Normal Classe        Conta Inicial         Conta Final      1234567890 Inicial    1234567890 Final   Identificador   Sld. Formula
                                                                                                        1234567890 Inicial    1234567890 Final    1234567890 Inicial    1234567890 Final   
 123  1234567890   001 12345678901234567890 12345678901234567890 12345678901234567890 Debito Analitica 12345678901234567890 12345678901234567890 12345678901234567890 12345678901234567890 Soma              1  123456789012
                                                                                                                                                                                           Diminui
                                                                                                                                                                                           Negrito
                                                                                                                                                                                           Total Geral
                                                                                                                                                                                           Linha Sem Valor
                                                                                                                                                                                           Traco
*/

cabec1  := STR0004 // "Plano      Ordem Linha   Entidade Gerencial    Entidade Superior Descricao            Normal Classe         Conta Inicial        Conta Final     Centro Custo Inicial   Centro Custo Final Ident. Sld. Formula"
cabec1	:= Stuff(Cabec1, 146, 20, Padr(AllTrim(CtbSayApro("CTT")) + STR0008, 20))
cabec1	:= Stuff(Cabec1, 167, 20, Padr(AllTrim(CtbSayApro("CTT")) + STR0009, 20))

If lItem .And. ! lClVl
	cabec2  := 				 Padr(AllTrim(CtbSayApro("CTD")) + STR0008, 20) +; //" Inicial"
				Space(001) + Padr(AllTrim(CtbSayApro("CTD")) + STR0009, 20) //" Final"
ElseIf ! lItem .And. lClVl
	cabec2  := 				 Padr(AllTrim(CtbSayApro("CTH")) + STR0008, 20) +; //" Inicial"
				Space(001) + Padr(AllTrim(CtbSayApro("CTH")) + STR0009, 20) //" Final"
ElseIf lItem .And. lClVl				
	cabec2  := 					Padr(AllTrim(CtbSayApro("CTD")) + STR0008, 20) +; //" Inicial"
				Space(001) + 	Padr(AllTrim(CtbSayApro("CTD")) + STR0009, 20) +; //" Final"
				Space(001) + 	Padr(AllTrim(CtbSayApro("CTH")) + STR0008, 20) +; //" Inicial"
				Space(001) + 	Padr(AllTrim(CtbSayApro("CTH")) + STR0009, 20) //" Final"
Else
	Cabec2	:= ""
EndIf

dbSelectArea("CT0")
cabec3 := ""
For nX := 5 to nQtEnt
	cDsc := IIf(dbSeek(xFilial("CT0")+"05"), Alltrim(CT0->CT0_DSCRES), "05")
	cabec3 += 	Padr(cDsc + STR0008, 20) + Space(001) + ; //" Inicial"
				Padr(cDsc + STR0009, 20) + Space(001) //" Final"
Next
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbTxt   := SPACE(10)
cbCont  := 0
li      := 80
m_pag   := 1

dbSelectArea("CTS")
dbSetOrder(1)

#IFDEF TOP 
	If TcSrvType() != "AS/400"          
	
		cQuery	:= " SELECT * "
		cQuery	+= " FROM "+ RetSqlName("CTS") 
		cQuery	+= " WHERE CTS_FILIAL = '" + xFilial("CTS") + "' AND "
		cQuery	+= " CTS_CODPLA >= '" + mv_par01 + "' AND "
		cQuery	+= " CTS_CODPLA <= '" + mv_par02 + "' AND "		
		cQuery	+= " CTS_ORDEM  >= '" + mv_par03 + "' AND " 
		cQuery	+= " CTS_ORDEM  <= '" + mv_par04 + "' AND " 
		cQuery	+= " CTS_CONTAG >= '" + mv_par05 + "' AND "
		cQuery	+= " CTS_CONTAG <= '" + mv_par06 + "' AND "
		If mv_par07 == 1 
			cQuery += " CTS_CLASSE = '1' AND "
		ElseIf mv_par07 == 2 
			cQuery	+= " CTS_CLASSE = '2' AND " 
		EndIf
		cQuery	+= " D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)		   
		
		If ( Select ( "CTS") <> 0 )
			dbSelectArea ( "CTS" )
			dbCloseArea ()
		Endif

  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),'CTS',.T.,.F.)		
  		
  		dbSelectArea("CTS")		
		dbGotop()
		  		
	Else
#ENDIF 

		bCondicao	:= { || (CTS->CTS_FILIAL == xFilial("CTS") .And.;
						CTS->CTS_CODPLA >= mv_par01 .And. CTS->CTS_CODPLA <= mv_par02 .And.;
						CTS->CTS_ORDEM  >= mv_par03 .And. CTS->CTS_ORDEM  <= mv_par04 .And. ;
						CTS->CTS_CONTAG >= mv_par05 .And. CTS->CTS_CONTAG <= mv_par06 ) }
						
						
		dbSelectArea("CTS")
		dbSetOrder(1) 
		MsSeek(xFilial("CTS")+mv_par01,.T.)

#IFDEF TOP 
	EndIf
#ENDIF    	

While ! Eof()

	#IFNDEF TOP
		If !Eval(bCondicao) 		
			dbSelectArea("CTS")
			dbSkip()
			Loop
		EndIf
		
		If (mv_par07 == 1  .And. CTS->CTS_CLASSE <> '1') .Or. ;
			(mv_par07 == 2 .And. CTS->CTS_CLASSE <> '2')		
			dbSelectArea("CTS")
			dbSkip()
			Loop			
		EndIf

	#ELSE
		If TcSrvType() == "AS/400"          	
			If !Eval(bCondicao) 		
				dbSelectArea("CTS")
				dbSkip()
				Loop
			EndIf
			
			If (mv_par07 == 1  .And. CTS->CTS_CLASSE <> '1') .Or. ;
				(mv_par07 == 2 .And. CTS->CTS_CLASSE <> '2')		
				dbSelectArea("CTS")
				dbSkip()
				Loop			
			EndIf			
		EndIf	
	#ENDIF
	
	
        
	If lEnd
		@PROW()+1,001 PSAY STR0005 // "CANCELADO PELO OPERADOR"
		Exit
	End
    
	If li > 58
		CtCGCCabec(,,,Cabec1,Cabec2+chr(13)+chr(10)+cabec3,dDataBase,Titulo,,"2",Tamanho)
	End

	@li,COL_PLANO			PSAY CTS->CTS_CODPLA
	@li,COL_ORDEM			PSAY CTS->CTS_ORDEM
	@li,COL_LINHA			PSAY CTS->CTS_LINHA
	@li,COL_ENTIDADEG		PSAY CTS->CTS_CONTAG
	@li,COL_ENTIDADES		PSAY CTS->CTS_CTASUP
	@li,COL_DESCRICAO		PSAY Left(CTS->CTS_DESCCG, 20)
	If CTS->CTS_NORMAL > "0" .And. CTS->CTS_NORMAL < "3"  .And. Len(aNormal) > 0
		@li,COL_NORMAL     	PSAY Left(Subs(aNormal[Val(CTS->CTS_NORMAL)], 3), 6)
	Endif
	If CTS->CTS_CLASSE > "0" .And. CTS->CTS_CLASSE < "3"  .And. Len(aClasse) > 0
		@li,COL_CLASSE     	PSAY Left(Subs(aClasse[Val(CTS->CTS_CLASSE)], 3), 9)
	Endif

	lNegrito	:= CTS->CTS_IDENT = "3" .Or. 	CTS->CTS_IDENT = "4" .Or.; 
												CTS->CTS_IDENT = "6"
	lTotal		:= CTS->CTS_IDENT = "4"
	lSeparador	:= CTS->CTS_IDENT = "5" .Or.	CTS->CTS_IDENT = "6"
	lTraco		:= CTS->CTS_DESCCG = "-"

	@li,COL_COL1I PSAY CTS->CTS_CT1INI
	@li,COL_COL1F PSAY CTS->CTS_CT1FIM
	If lCusto	
		@li,COL_COL2I PSAY CTS->CTS_CTTINI
		@li,COL_COL2F PSAY CTS->CTS_CTTFIM
	Endif
	
	If lTraco
		@li,COL_IDENTIFI	PSAY Left(Subs(aIdent[6], 3), 15)
	ElseIf lSeparador
		@li,COL_IDENTIFI	PSAY Left(Subs(aIdent[5], 3), 15)
	ElseIf lTotal
		@li,COL_IDENTIFI	PSAY Left(Subs(aIdent[4], 3), 15)
	ElseIf lNegrito
		@li,COL_IDENTIFI	PSAY Left(Subs(aIdent[3], 3), 15)
	ElseIf CTS->CTS_IDENT = "1" .Or. CTS->CTS_IDENT = "2"
		@li,COL_IDENTIFI	PSAY Left(Subs(aIdent[Val(CTS->CTS_IDENT)], 3), 15)
	Endif
	
	@li,COL_SALDO    		PSAY CTS->CTS_TPSALD
	@li ++,COL_FORMULA 	PSAY Left(CTS->CTS_FORMUL, 12)

	If Len(Trim(CTS->CTS_DESCCG)) > 20
		@li,COL_DESCRICAO		PSAY Subs(CTS->CTS_DESCCG, 21, 20)
	Endif

	If lItem .And. ! Empty(CTS->CTS_CTDINI+CTS->CTS_CTDINI)
		@li,COL_COL1BI PSAY CTS->CTS_CTDINI
		@li,COL_COL1BF PSAY CTS->CTS_CTDFIM
	Endif
	If lClVl .And. ! Empty(CTS->CTS_CTHINI+CTS->CTS_CTHINI)
		If ! lItem
			@li,COL_COL1BI PSAY CTS->CTS_CTHINI
			@li,COL_COL1BF PSAY CTS->CTS_CTHINI
		Else
			@li,COL_COL2BI PSAY CTS->CTS_CTHINI
			@li,COL_COL2BF PSAY CTS->CTS_CTHFIM
		Endif
	Endif
	If 	(lItem .And. ! Empty(CTS->CTS_CTDINI+CTS->CTS_CTDINI)) .Or.;
		(lClVl .And. ! Empty(CTS->CTS_CTHINI+CTS->CTS_CTHINI)) .Or.;
		(Len(Trim(CTS->CTS_DESCCG)) > 20)
		li ++
	Endif

	If nQtEnt>4
		nCol := 1
		For nX := 5 to nQtEnt
			@li,nCol PSAY &("CTS->CTS_E"+StrZero(nX,2)+"INI")
			nCol+=21
			@li,nCol PSAY &("CTS->CTS_E"+StrZero(nX,2)+"FIM")
			nCol+=21
		Next nX
		li++
	EndIf
	
	cPlano := CTS->CTS_CODPLA
	DbSelectArea("CTS")
	DbSkip()
	

	If cPlano <> CTS->CTS_CODPLA .Or. Eof()
		@ li++,00 PSAY __PrtfatLine()
	Endif
EndDo
       
If li != 80
	Roda(cbcont,cbtxt,Tamanho)
End                   

#IFDEF TOP
	If TcSrvType() != "AS/400"
		dbSelectArea("CTS")
		dbCloseArea()
		ChKFile("CTS")
	Endif
#ENDIF


dbSelectArea("CTS")
dbSetOrder(1)

If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	Ourspool(wnrel)
End

MS_FLUSH()

Return
