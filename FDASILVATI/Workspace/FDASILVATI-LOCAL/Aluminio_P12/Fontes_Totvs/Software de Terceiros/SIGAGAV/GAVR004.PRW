#INCLUDE "PROTHEUS.CH"
#INCLUDE "GAVR004.CH"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GAVR004 ³ Autor ³Joeudo Santana Ferreira ³ Data ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Sumario de Eventos 			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/   

Function GAVR004()
Local oReport
Private cPerg := "GVR004"       

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef()
	oReport:PrintDialog()
Else
	GAVR004R3()   
EndIf
Return  
                                      
                                                                 
/*     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ReportDef³Autor  ³Joeudo Santana Ferreira³Data  ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 	Relatorio de Sumario de Eventos     		              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ oExpO1: Objeto do relatorio                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                         
Static Function ReportDef()
Local oReport 
Local oSection1    
Local oSection2    
Local oSection3    
Local oCell
Local oBreak

Local cTitle := OemToAnsi(STR0006) //"Relatório de Faturas Emitidas"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                                   ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ mv_par01  //  Armazem De  ?                                            ³
//³ mv_par02  //          Ate ?                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                                                                    
oReport := TReport():New("GAVR004",cTitle,"GVR004",{|oReport| ReportPrint(oReport)},STR0003+"-"+STR0001+STR0002) //'Relatório de pedidos sem código de serviço'
oReport:SetLandscape()  
oReport:HideParamPage() 
oReport:SetTotalInLine(.F.) 
   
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                                                                        ³
//³                      Definicao das Secoes                              ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 01                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,"Assunto" ,{"FSR"},/*aOrdem*/)  //'NÚMERO DA PRÉ-FATURA'

TRCell():New(oSection1,"FSR_ASSUNT","FSR",STR0010 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"DESCRI",,"Descrição" /*Titulo*/,/*Picture*/,120,/*lPixel*/,/*{|| code-block de impressao }*/)

oSection1:SetHeaderSection(.F.) //Nao imprime o cabeçalho da secao      


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 02                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oSection2:= TRSection():New(oSection1,STR0006,{"FSR"},/*aOrdem*/)  //'ASSUNTOS CORRESPONDENTES'

//TRCell():New(oSection2,"FSR_ASSUNT","FSR",STR0010 /*Titulo*/,/*Picture*/,TamSx3("FSR_ASSUNT")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"FSR_DATA","FSR",STR0011  /*Titulo*/,/*Picture*/,TamSx3("FSR_DATA")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"FSR_TIMEK","FSR",STR0012 /*Titulo*/,/*Picture*/,TamSx3("FSR_TIMEK")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"FSA_APELID","FSA",STR0013 /*Titulo*/,/*Picture*/,TamSx3("FSA_APELID")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"FSR_TIPEVC","FSR",STR0014 /*Titulo*/,/*Picture*/,TamSx3("FSR_TIPEVC")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"DESCRI",,STR0015 /*Titulo*/,/*Picture*/,50,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"NARRAT",,STR0016 /*Titulo*/,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"FSR_VLRUNI","FSR",STR0017 /*Titulo*/,,TamSx3("FSR_VLRUNI")[1],/*lPixel*/,/*{|| code-block de impressao }*/)//
TRCell():New(oSection2,"FSR_VLREAL","FSR",STR0018 /*Titulo*/,,TamSx3("FSR_VLREAL")[1],/*lPixel*/,/*{|| code-block de impressao }*/)

//Faz o alinhamento do cabecalho das celulas
oSection2:Cell("FSR_VLRUNI"):SetHeaderAlign("CENTER")
oSection2:Cell("FSR_VLREAL"  ):SetHeaderAlign("CENTER")

oSection2:SetHeaderSection() //Define o cabecalho da secao como padrao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 03                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oSection3 := TRSection():New(oSection2, STR0019) //"Totais por Assunto"

TRCell():New(oSection3,"TXTTOTAL"	,       , 	,								     , 17 ,/*lPixel*/,/*CodeBlock*/) //"Totais"	
TRCell():New(oSection3,"FSA_APELID","FSA",STR0013 /*Titulo*/,/*Picture*/,TamSx3("FSA_APELID")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"FSR_TIPEVC","FSR",STR0014 /*Titulo*/,/*Picture*/,TamSx3("FSR_TIPEVC")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"DESCRI",,STR0015 /*Titulo*/,/*Picture*/,49,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"NARRAT",,STR0016 /*Titulo*/,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"FSR_VLRUNI"	   ,		  , STR0017 ,PesqPict("FSR","FSR_VLRUNI") , TamSx3("FSR_VLRUNI")[1] ,/*lPixel*/,/*CodeBlock*/)//"Valor Original"
TRCell():New(oSection3,"FSR_VLREAL"	   ,		  , STR0018 ,PesqPict("FSR","FSR_VLREAL") , TamSx3("FSR_VLREAL")[1] ,/*lPixel*/,/*CodeBlock*/)//"Valor Original"

//Oculta as celulas
oSection3:Cell("FSA_APELID"  ):Hide()
oSection3:Cell("FSR_TIPEVC"  ):Hide()
oSection3:Cell("DESCRI"  ):Hide()
oSection3:Cell("NARRAT"  ):Hide()

oSection3:SetHeaderSection(.F.)	//Nao imprime o cabeçalho da secao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 04                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection4 := TRSection():New(oSection3, STR0020) //"Total Geral"

TRCell():New(oSection4,"TXTTOTALG"	,       , STR0020	,								, 17 ,/*lPixel*/,/*CodeBlock*/) //"Total Geral"
TRCell():New(oSection4,"FSA_APELID","FSA",STR0013 /*Titulo*/,/*Picture*/,TamSx3("FSA_APELID")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection4,"FSR_TIPEVC","FSR",STR0014 /*Titulo*/,/*Picture*/,TamSx3("FSR_TIPEVC")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection4,"DESCRI",,STR0015 /*Titulo*/,/*Picture*/,50,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection4,"NARRAT",,STR0016 /*Titulo*/,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection4,"FSR_VLRUNI"	,		  , STR0017 , PesqPict("FSR","FSR_VLRUNI") , TamSx3("FSR_VLRUNI")[1] ,/*lPixel*/,/*CodeBlock*/)//"Valor Original"
TRCell():New(oSection4,"FSR_VLREAL"	,		  , STR0018 , PesqPict("FSR","FSR_VLREAL") , TamSx3("FSR_VLREAL")[1] ,/*lPixel*/,/*CodeBlock*/)//"Valor Original"

//Oculta as celulas
oSection4:Cell("FSA_APELID"  ):Hide()
oSection4:Cell("FSR_TIPEVC"  ):Hide()
oSection4:Cell("DESCRI"  ):Hide()
oSection4:Cell("NARRAT"  ):Hide()

oSection4:SetHeaderSection(.F.)	//Nao imprime o cabeçalho da secao



Return(oReport) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³ReportPrint ºAutor  | Joeudo Santana Ferreira ºData  ³ 09/28/06    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Funcao para exibição dos dados utilizados no relatorio           º±±
±±º          ³  Imprime cabecalho e corpo.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/       
Static Function ReportPrint(oReport)
                                           
Local oSection1  := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1) 
Local oSection3 := oReport:Section(1):Section(1):Section(1)                        
Local oSection4 := oReport:Section(1):Section(1):Section(1):Section(1)                        
Local nTot1:=0,nTot2:=0
Local nTotG1:=0,nTotG2:=0
Local cAssunt	:= ""   
Local nLinha	:= 0    
Local nVlrUni  := 0
Local nVlreal	:= 0
Local mNarrat                              
                                           

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicoes da secao 3.	(Totais por assunto)		    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection3:Cell("TXTTOTAL"):SetBlock( { || STR0021 } )	// "TOTAL POR ASSUNTO :"
oSection3:Cell("FSR_VLRUNI" ):SetBlock( { || nTot1 } )
oSection3:Cell("FSR_VLREAL" ):SetBlock( { || nTot2 } )

oSection3:Cell("FSR_VLRUNI"	 ):Picture( TM(nTot1,17,2))
oSection3:Cell("FSR_VLREAL"	 ):Picture( TM(nTot2,17,2))


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicoes da secao 3.	(Total Geral)		    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection4:Cell("TXTTOTALG"):SetBlock( { || STR0022 } )	// "TOTAL GERAL : "
oSection4:Cell("FSR_VLRUNI" ):SetBlock( { || nTotG1 } )
oSection4:Cell("FSR_VLREAL" ):SetBlock( { || nTotG2 } )

oSection4:Cell("FSR_VLRUNI"	 ):Picture( TM(nTotG1,17,2))
oSection4:Cell("FSR_VLREAL"	 ):Picture( TM(nTotG2,17,2))


	oSection1:BeginQuery()

	BeginSql Alias 'QRYFSR'      
		SELECT DISTINCT 
		FSR.* ,
		FSA.FSA_NOME,FSA_APELID
		FROM %table:FSR% FSR, %table:FSA% FSA
		WHERE FSR_FILIAL = %xFilial:FSR%   
		 AND FSA_FILIAL = %xFilial:FSA% 
		 AND FSR_DATA   BETWEEN %exp:MV_PAR01% AND %exp:MV_PAR02% 
		 AND FSR_ASSUNT BETWEEN %exp:MV_PAR03% AND %exp:MV_PAR04%
		 AND FSR_TIMEK  BETWEEN %exp:MV_PAR05% AND %exp:MV_PAR06% 
		 AND FSR_TIPEVC BETWEEN %exp:MV_PAR07% AND %exp:MV_PAR08% 
		 AND FSR.FSR_TIMEK = FSA.FSA_CODIGO 
		 AND FSR.%NotDel% 		 
		 AND FSA.%NotDel%
		 ORDER BY FSR.FSR_ASSUNT, FSR.FSR_DATA, FSR.FSR_TIMEK, FSR.FSR_TIPEVC 

	EndSql
		                                 				
	oSection1:EndQuery() 

While   !oReport:Cancel() .And. ('QRYFSR')->(!Eof())
  
  	oReport:SetTitle(STR0006)  
  	       
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se deve Considerar Pre-Fatura, chama funcao que verifica o status da pre-fatura³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If MV_PAR09 <> 1
   	If !VerPreFat('QRYFSR')
   		('QRYFSR')->(dbSkip())
   		Loop
   	EndIf
   EndIf

	
	If cAssunt != ('QRYFSR')->FSR_ASSUNT
                         		          
		oSection1:init() 

  		
		Osection1:Cell("FSR_ASSUNT"):SetValue(('QRYFSR')->FSR_ASSUNT)	
		Osection1:Cell("DESCRI"):SetValue( Posicione("FSB",1,xFilial("FSB")+('QRYFSR')->FSR_ASSUNT,"FSB_DESCRI"))			
  		oSection1:PrintLine()  	
  		oSection1:finish()
// 		Osection1:Cell("FSR_VLRUNI"):SetValue(('QRYFSR')->FSR_VLRUNI)
// 		Osection1:Cell("FSR_VLREAL"):SetValue(('QRYFSR')->FSR_VLREAL)
		cAssunt := ('QRYFSR')->FSR_ASSUNT 

	  				
	EndIf    	
            	
	Do While  !oReport:Cancel() .And. ('QRYFSR')->(!Eof()) .And. cAssunt ==  ('QRYFSR')->FSR_ASSUNT                                                                             

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Para assuntos diferentes, faz a impressao.                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
      oSection2:init()        
      Osection2:Cell("FSR_DATA"):SetValue(('QRYFSR')->FSR_DATA)
      Osection2:Cell("FSR_TIMEK"):SetValue(('QRYFSR')->FSR_TIMEK)
      Osection2:Cell("FSA_APELID"):SetValue(('QRYFSR')->FSA_APELID) 
      Osection2:Cell("FSR_TIPEVC"):SetValue(('QRYFSR')->FSR_TIPEVC)     
	   Osection2:Cell("DESCRI"):SetValue(GavIdioma ("FSQ", ('QRYFSR')->FSR_TIPEVC,Nil,('QRYFSR')->FSR_ASSUNT))  
	 		
	 		
		mNarrat   := MSMM( ('QRYFSR')->FSR_CODMPL,,,,,,,,,"FTZ")
          
      If !Empty( mNarrat )
   	   Osection2:Cell("NARRAT"):SetValue(mNarrat) 
      EndIf

	 	oReport:IncMeter()          		

 		If (oReport:row()+oReport:lineheight()* nLinha) > oReport:PageHeight()
 			oReport:EndPage()   
 			nLinha:= 0                                                      
 		EndIf  
	 		
	 	Osection2:Cell("FSR_VLRUNI"):SetValue(('QRYFSR')->FSR_VLRUNI)
	 	Osection2:Cell("FSR_VLREAL"):SetValue(('QRYFSR')->FSR_VLREAL)	 		   		                                                
	 	oSection2:PrintLine()
	 	nTot1+=('QRYFSR')->FSR_VLRUNI
	 	nTot2+=('QRYFSR')->FSR_VLREAL
	 	('QRYFSR')->(dbSkip())  


	EndDo	
	oReport:ThinLine()
	oSection2:finish()
	oSection3:Init()
	oSection3:PrintLine()
	oSection3:Finish()
	oReport:ThinLine()
   nTotG1+=nTot1
	nTotG2+=nTot2   
	nTot1:=0
	nTot2:=0
EndDo                      
oSection4:Init()  
oSection4:PrintLine()
oSection4:Finish()
oReport:ThinLine()
Return( NIL )     


/*
---------------------------------------------------------- RELEASE 3 ---------------------------------------------
*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GAVR004   º Autor ³ Fernando Salvatori º Data ³ 01/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Sumario de Eventos                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVR004R3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1			:= STR0001//"Este programa tem como objetivo imprimir relatorio "
Local cDesc2			:= STR0002//"de acordo com os parametros informados pelo usuario."
Local cDesc3			:= STR0003//"SUMARIO DE EVENTOS"
Local cPict				:= ""
Local titulo			:= STR0003//"SUMARIO DE EVENTOS"
Local nLin				:= 80
Local Cabec1			:= ""
Local Cabec2			:= ""
Local imprime			:= .T.
Local aOrd				:= {}
Local cArqTrb     		:= ""
Local cPerg       		:= "GVR004    "

Private lEnd			:= .F.
Private lAbortPrint		:= .F.
Private CbTxt			:= ""
Private limite			:= 220
Private tamanho			:= "G"
Private nomeprog		:= "GAVR004"
Private nTipo			:= 18
Private aReturn	   		:= { STR0004, 1, STR0005, 2, 2, 1, "", 1}//"Zebrado"//"Administracao"
Private nLastKey		:= 0
Private cbcont			:= 00
Private CONTFL			:= 01
Private m_pag			:= 01
Private wnrel			:= "GAVR004"
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastra Perguntas do Relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutSx1(cPerg,"01","Data De ?"						,"","","mv_ch1" ,"D",08,0,0,"G","",""   	,"","","MV_PAR01"	,""				,"","",""   						,"" ,"",""						,"","",""					,"","","","","","")
PutSx1(cPerg,"02","Data Ate ?"						,"","","mv_ch2" ,"D",08,0,0,"G","",""   	,"","","MV_PAR02"	,""				,"","",""   						,"" ,"",""						,"","",""					,"","","","","","")
PutSX1(cPerg,"03","Assunto De ?"					,"","","mv_ch3" ,"C",10,0,0,"G","","FSB"	,"","","MV_PAR03"	,""				,"","",""   						,"" ,"",""						,"","",""					,"","","","","","")
PutSX1(cPerg,"04","Assunto Ate ?"					,"","","mv_ch4" ,"C",10,0,0,"G","","FSB" 	,"","","MV_PAR04"	,""				,"","",""   						,"" ,"",""						,"","",""					,"","","","","","")
PutSx1(cPerg,"05","Timekeepers De ?"				,"","","mv_ch5" ,"C",08,0,0,"G","","FSA"	,"","","MV_PAR05"	,""				,"","",""   						,"" ,"",""						,"","",""					,"","","","","","")
PutSx1(cPerg,"06","Timekeepers Ate ?"				,"","","mv_ch6" ,"C",08,0,0,"G","","FSA"	,"","","MV_PAR06"	,""				,"","",""   						,"" ,"",""						,"","",""					,"","","","","","")
PutSx1(cPerg,"07","Tipo de Evento De?"				,"","","mv_ch7" ,"C",08,0,0,"G","","FSQ"	,"","","MV_PAR07"	,""				,"","",""   						,"" ,"",""						,"","",""					,"","","","","","")
PutSx1(cPerg,"08","Tipo de Evento Ate ? "			,"","","mv_ch8" ,"C",08,0,0,"G","","FSQ"	,"","","MV_PAR08"	,""				,"","",""   						,"" ,"",""						,"","",""					,"","","","","","")
PutSx1(cPerg,"09","Amarra Evento X Pre-Fatuta ?"	,"","","mv_ch9" ,"N",01,0,0,"C","",""   	,"","","MV_PAR09"	,"Nao Amarra"	,"","","","Pré-Fat.Abertas"			,"" ,"","Pré-F. Fechadas"  		,"","","Qualquer P.Fat."	,"","","","","","")
PutSx1(cPerg,"10","Pre-Fatura De ? "				,"","","mv_cha" ,"C",06,0,0,"G","","FSP"	,"","","MV_PAR10"	,""				,"","",""   						,"" ,"",""						,"","",""					,"","","","","","") 
PutSx1(cPerg,"11","Pre-Fatura Ate "					,"","","mv_chb" ,"C",06,0,0,"G","","FSP"	,"","","MV_PAR11"	,""				,"","",""   						,"" ,"",""						,"","",""					,"","","","","","")
Pergunte( cPerg , .F. )
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint("FSR",NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.T.)
	
If nLastKey == 27
	Return
Endif
	
SetDefault(aReturn,"FSR")
	
If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa query para criacao do arquivo de trabalho                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({|| RunQuery(@cArqTrb) },Titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fechando arquivo temporario.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNQUERY  º Autor ³ Fernando Salvatori º Data ³ 01/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Cria arquivo temporario com dados utilizados no relatorio. º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVR004                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunQuery(cArqTrb)

Local cQuery := ""	//Instrucoes SQL

cQuery := "SELECT DISTINCT "
cQuery += "		FSR.*, FSA.FSA_NOME "
cQuery += "FROM " +	RetSQLName("FSR") + " FSR, "
cQuery += 				RetSQLName("FSA") + " FSA, "
cQuery += "WHERE 	FSR.FSR_FILIAL = '"	+ xFilial("FSR")	+	"' "
cQuery += "		AND FSA.FSA_FILIAL = '"	+ xFilial("FSA")	+	"' "
cQuery += "  	AND FSR.FSR_DATA   BETWEEN '"+DtoS(MV_PAR01)	+"' AND '"+DtoS(MV_PAR02)	+"' "
cQuery += "  	AND FSR.FSR_ASSUNT BETWEEN '"+MV_PAR03			+"' AND '"+MV_PAR04			+"' "
cQuery += "  	AND FSR.FSR_TIMEK  BETWEEN '"+MV_PAR05			+"' AND '"+MV_PAR06			+"' "
cQuery += "  	AND FSR.FSR_TIMEK = FSA.FSA_CODIGO "
cQuery += "  	AND FSR.FSR_TIPEVC BETWEEN '"+MV_PAR07			+"' AND '"+MV_PAR08			+"' "
cQuery += "  	AND FSR.D_E_L_E_T_ <> '*' "
cQuery += "  	AND FSA.D_E_L_E_T_ <> '*' "
cQuery += "ORDER BY FSR.FSR_ASSUNT, FSR.FSR_DATA, FSR.FSR_TIMEK, FSR.FSR_TIPEVC "
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Comandos de execucao da query                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery( cQuery )
	
If Select("TRB") > 0
	TRB->( dbCloseArea() )
EndIf
	
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Altera tipos das variaveis, pois o padrao SQL eh sempre string      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TCSetField("TRB", "FSR_VLRUNI", "N" , TamSX3("FSR_VLRUNI")[1] , TamSX3("FSR_VLRUNI")[2] )
TCSetField("TRB", "FSR_VLREAL", "N" , TamSX3("FSR_VLREAL")[1] , TamSX3("FSR_VLREAL")[2] )
TCSetField("TRB", "FSR_DATA"  , "D" , TamSX3("FSR_DATA")[1]   , TamSX3("FSR_DATA")[2]   )

Return Nil



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³RUNREPORT º Autor ³ Fernando Salvatori º Data ³  01/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nCount     := 0								//	Contador do Relatorio
Local cAssunt    := ""								//	Assunto do Contrato
Local aCol       := Array(12)						//	Colunas do relatorio (12 colunas)
Local aTextMemo  := {}								//	Array com Texto Memo para impressao
Local mNarrat    := ""								//	Texto contendo a Narrativa
Local nLoop      := 0								//	Var. auxiliar para loop
Local nSubTVUnit := 0								//	Valor SubTotal de Valor Unitario
Local nSubTVTot  := 0								//	Valor SubTotal de Valor Real
Local nTotTVUnit := 0								//	Valor Total de Valor Unitario
Local nTotTVTot  := 0								//	Valor Total de Valor Real

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configuracao das colunas do relatorio                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCol[01] := 010 //"Data"
aCol[02] := 020 //"Timek."
aCol[03] := 030 //"Nome Timekeeper"
aCol[04] := 062 //"Evento"
aCol[05] := 070 //"Nome Evento"
aCol[06] := 120 //"Complemento"
aCol[07] := 176 //"Vlr Unit"
aCol[08] := 193 //"Vlr Real"

dbSelectArea("TRB")
TRB->( dbGoTop() )
SetRegua(0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varre arquivo temporario para impressao dos dados                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do While TRB->( !Eof() ) .And. !lAbortPrint

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o filtro do SetPrint³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(aReturn[7]) .And. !TRB->(&(aReturn[7]))
		TRB->(DbSkip())
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAbortPrint
		@nLin,00 PSAY STR0007//"*** CANCELADO PELO OPERADOR ***"
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se deve Considerar Pre-Fatura, chama funcao que verifica o status da pre-fatura³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If MV_PAR09 <> 1
   	If !VerPreFat("TRB")
   		TRB->(dbSkip())
   		Loop
   	EndIf
   EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio. . .                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 55
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
		cAssunt := ""
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Para assuntos diferentes, faz a impressao.                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAssunt != TRB->FSR_ASSUNT
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime cabecalho do relatorio.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		GVR004Cab(@nLin,aCol)
		cAssunt := TRB->FSR_ASSUNT
	EndIf

	Do While TRB->( !Eof() ) .And. cAssunt == TRB->FSR_ASSUNT .And. !lAbortPrint

		IncRegua()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do cabecalho do relatorio. . .                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLin > 55
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime cabecalho do relatorio.                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			GVR004Cab(@nLin,aCol)
		Endif
			
		@nLin,aCol[01] PSAY DtoC(TRB->FSR_DATA)
		@nLin,aCol[02] PSAY TRB->FSR_TIMEK
		@nLin,aCol[03] PSAY TRB->FSA_NOME
		@nLin,aCol[04] PSAY TRB->FSR_TIPEVC
		@nLin,aCol[05] PSAY GavIdioma ("FSQ", TRB->FSR_TIPEVC,Nil,TRB->FSR_ASSUNT)
			
		mNarrat   := MSMM( TRB->FSR_CODMPL,,,,,,,,,"FTZ")
			
		If !Empty( mNarrat )
			aTextMemo := aClone( BMKMem2Arr(mNarrat, 50) )
				
			If Len( aTextMemo ) > 1
				For nLoop := 1 to Len( aTextMemo )
					@nLin,aCol[06] PSAY aTextMemo[nLoop]
					nLin += 1
						
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Impressao do cabecalho do relatorio. . .                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nLin > 55
						Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
						nLin := 8
							
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Imprime cabecalho do relatorio.                                     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						GVR004Cab(@nLin,aCol)
					Endif
						
				Next nLoop
				nLin -= 1
			Else
				If !Empty(aTextMemo)
					@nLin,aCol[06] PSAY aTextMemo[1]
				Endif					
			EndIf
				
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao dos valores do relatorio.                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@nLin,aCol[07] PSAY TransForm(TRB->FSR_VLRUNI,PesqPict("FSR","FSR_VLRUNI"))
		@nLin,aCol[08] PSAY TransForm(TRB->FSR_VLREAL,PesqPict("FSR","FSR_VLREAL"))
			
		nSubTVUnit += TRB->FSR_VLRUNI
		nSubTVTot  += TRB->FSR_VLREAL
			
		nLin += 1
			
		TRB->( dbSkip() )
	EndDo
		
	@nLin,00 PSAY __PrtThinLine()
	nLin += 1
		
	@nLin,148 PSAY STR0008//"Sub-Total do Assunto"
	@nLin,aCol[07] PSAY TransForm(nSubTVUnit,PesqPict("FSR","FSR_VLRUNI"))
	@nLin,aCol[08] PSAY TransForm(nSubTVTot,PesqPict("FSR","FSR_VLREAL"))
	nLin += 1
		
	nTotTVUnit += nSubTVUnit
	nTotTVTot  += nSubTVTot
	nSubTVUnit := 0
	nSubTVTot  := 0
	
   nCount++
	
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime o total geral do relatorio.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCount > 0
	@nLin,00 PSAY __PrtThinLine()
	nLin += 1
	
	@nLin,150 PSAY STR0009//"Total do Assunto"
	@nLin,aCol[07] PSAY TransForm(nTotTVUnit,PesqPict("FSR","FSR_VLRUNI"))
	@nLin,aCol[08] PSAY TransForm(nTotTVTot,PesqPict("FSR","FSR_VLREAL"))
	
	Roda(CbCont,cbtxt,Tamanho)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
	
MS_FLUSH()

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVR004Cab ºAutor  ³Fernando Salvatori  º Data ³ 03/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime cabecalho no corpo do Relatorio                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVR004                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVR004Cab(nLin,aCol)

@nLin,00 PSAY STR0010										//"Assunto: "
@nLin,10 PSAY TRB->FSR_ASSUNT + " - " + Posicione("FSB",1,xFilial("FSB")+TRB->FSR_ASSUNT,"FSB_DESCRI")
nLin += 2

@nLin,aCol[01] PSAY STR0011									//"Data"
@nLin,aCol[02] PSAY STR0012									//"Timek."
@nLin,aCol[03] PSAY STR0013									//"Nome Timekeeper"
@nLin,aCol[04] PSAY STR0014									//"Evento"
@nLin,aCol[05] PSAY STR0015									//"Nome Evento"
@nLin,aCol[06] PSAY STR0016									//"Complemento"
@nLin,aCol[07] PSAY PadL(STR0017,TamSX3("FSR_VLRUNI")[1])	//"Vlr Unit"
@nLin,aCol[08] PSAY PadL(STR0018,TamSX3("FSR_VLREAL")[1])	//"Vlr Real"

nLin += 1

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VERPREFAT ºAutor  ³Ronald Piscioneri   º Data ³ 21/12/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Caso o usuario tenha escolhido amarrar os Eventos com as    º±±
±±º          ³Pre-Faturas, esta funcao faz a consistencia entre os parame-º±±
±±º          ³tros relativos a Pre-Faturas. Por ser opcional a amarracao  º±±
±±º          ³entre Eventos e Pre-Faturas, nao foi possivel incluir a pes-º±±
±±º          ³quisa entre as Pre-Faturas na query que monta o arquivo de  º±±
±±º          ³trabalho.                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGAV - Gestao Advocaticia                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerPreFat(cAlias)

Local lRet 			:= .T.	// Retorno desta funcao
Local aAreaFSP		:= {}		// Guarda area de trabalho atual da tabela FSP (Pre-Faturas)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se deve considerar pre-fatura e o campo de amarracao P.Fat X Eventos estiver vazio, nao prossegue³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Alltrim((cAlias)->FSR_IDPFAT) == ""
	lRet := .F.
EndIf
    	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se, havendo Pre-Fatura, esta' dentro dos status escolhidos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
      	
	aAreaFSP := FSP->(GetArea())
   dbSelectArea("FSP")
   dbSetOrder(2)	//	FSP_FILIAL + FSP_IDPFAT
   If (dbSeek(xFilial("FSP")+(cAlias)->FSR_IDPFAT))
      		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a Pre-Fatura esta' dentro da faixa de Pre-Faturas, conforme parametros³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FSP->FSP_NUMPFA < MV_PAR10 
			lRet := .F.
		EndIf
		If lRet
		   If FSP->FSP_NUMPFA > MV_PAR11
		     	lRet := .F.
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se nao for para considerar todas as pre-faturas, verifica se estao³
		//³em aberto ou fechadas, conforme parametros informados             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
     	If MV_PAR09 <> 4
      		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Considera Pre-Faturas em Aberto³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
     		If MV_PAR09 == 2 .And. ( FSP->FSP_STATUS <> "1" .OR. FSP->FSP_STATUS <> "2" )
     			lRet := .F.
     		EndIf
      			   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Considera Pre-Faturas Fechadas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
     		If lRet .And. MV_PAR09 == 3 .And. ( FSP->FSP_STATUS <> "3" .OR. FSP->FSP_STATUS <> "4" .OR. FSP->FSP_STATUS <> "5" .OR. FSP->FSP_STATUS <> "6" )
     			lRet := .F.
     		EndIf
     	EndIf
	Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se nao achou a pre-fatura, tambem nao sera' considerada,                  ³
		//³ pois se foi parametrizado, deve haver ligacao entre Eventos e Pre-Faturas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
     	lRet := .F.
   EndIf

   RestArea(aAreaFSP)
EndIf

dbSelectArea((cAlias))
      	
Return lRet