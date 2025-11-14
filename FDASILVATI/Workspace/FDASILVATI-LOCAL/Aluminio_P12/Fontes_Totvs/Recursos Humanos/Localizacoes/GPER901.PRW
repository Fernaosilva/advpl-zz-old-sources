#INCLUDE "Protheus.CH"     
#INCLUDE "GPER901.CH"
#DEFINE   nColMax	2350 
#DEFINE   nLinMax	2450

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER901   ºAutor            ³Tiago Malta         º Data ³  09/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mapa de Liquidação IRT.                                               º±±
±±º          ³                                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data     ³ BOPS           ³  Motivo da Alteracao                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tiago Malta ³ 05/03/10 ³----------------³ Criação do parametro de periodo.       ³±±     
±±³Claudinei S.³ 14/12/11 ³00000032280/2011³ Inclusão do período de apuração no     ³±±   
±±³            ³          ³          TEELU5³ cabeçalho do relatório.                ³±±
±±³Mohanad Odeh³ 27/02/12 ³00000003643/2012³ Ajuste na definição do tamanho dos     ³±± 
±±³            ³          ³          TENHDD³ campos de pergunta (SX1) Filial De e   ³±± 
±±³            ³          ³                ³ Filial Até na função AjustaSX1         ³±±
±±³Fabio G.	   ³ 04/06/12 ³00000017300/2012³ Inclusao da opcao Nacinalidade no Rela-³±±   
±±³            ³          ³          TFID88³ torio.									³±±    
±±³M. Silveira ³ 23/08/13 ³          THSF49³ Ajuste no cabecalho para atender a LGT.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function GPER901()

Local Titulo   	:= STR0001
Local cDesc    	:= STR0001
Local WnRel     := "GPER901"
Local aOrd	    := {}   

Private cAlias   := "SRA"
Private cPerg    := "GPER901" 
Private aReturn	 := { STR0002, 1,STR0003, 2, 2, 1,'',1 }
Private cAliasSra:=""     
Private cQuerySra:="" 
Private aInfo    := {}

   	AjustaSx1()
   	
	Pergunte(cPerg,.F.)

	WnRel 	:= SetPrint( cAlias,WnRel,cPerg,@Titulo,cDesc,,,.F.,aOrd,,,,.F. )	

	If nLastKey == 27
		Return
	EndIf
	
	SetDefault(aReturn,cAlias)
	
	If nLastKey == 27
		Return
	EndIf

	Processa({|lEnd| GPER901P() })
     
	IF SELECT(cAliasSra) > 0
		(cAliasSra)->( dbCloseArea() ) 
	Endif
	
	MS_FLUSH() 
	
Return()    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER901P  ºAutor  ³Tiago Malta         º Data ³  02/09/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processa o Relatorio                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GPER901P()

Local cFilDe    := ""		//	Filial De
Local cFilAt    := ""		//	Filial Até
Local cFilAtu	:= "!!"		//	Filial que esta sendo impressa
Local cMatDe    := ""		//	Matricula De
Local cMatAt    := ""		//	Matricula Até
Local cCCDe     := ""		//	Centro de Custo De 
Local cCCAt     := ""		//	Centro de Custo Até
Local cSit      := ""		//	Situacoes a Imp.
Local cCat      := ""		//	Categorias a Imp.
Local cPer      := ""       //  Periodo
Local cNPG      := ""       //  Numero de Pag.
Local cDtEmissa := ""		//  Data da emissao
Local cSitQuery := ""
Local cCatQuery := ""
Local nReg      := 0  
Local nAlt      := 0 
Local nValorIRT := 0
Local cPathPict := GetSrvProfString("Startpath","")
Local nSaltot   := 0 
Local nValtot   := 0   
Local nBaseIrt  := 0  
Local cAlias    := 0
Local cPAno     := ""
Local cPMes		:= ""
Local nNac		:= 0
Local nNumPg	:= 1

Private oFont10,oFont10n,oFont12,oFont12n,oFont14n


	IF Substr(cPathPict,Len(cPathPict),1) <> "\"
		cPathPict += "\"
	Endif 
	
	cPathPict += "LogoIrt.bmp"  
	
	cFilDe := MV_PAR01			//	Filial De
	cFilAt := MV_PAR02			//	Filial Até
	cMatDe := MV_PAR03			//	Matricula De
	cMatAt := MV_PAR04			//	Matricula Até
	cCCDe  := MV_PAR05			//	Centro de Custo De 
	cCCAt  := MV_PAR06			//	Centro de Custo Até
	cSit   := MV_PAR07			//	Situacoes a Imp.
	cCat   := MV_PAR08			//	Categorias a Imp.
	cPer   := MV_PAR09			//	Periodo
	cNPG   := MV_PAR10			//	Numero de Pag.
	cNac   := MV_PAR11	   		//	Nacionalidade
	cPAno  := SUBSTR(cPer,1,4)  //	Ano de apuração
	cPMes  := SUBSTR(cPer,5,2)  //  Mes de apuração	
	cDtEm  := MV_PAR12  		//  Data de emissao
	cTMoeda:= MV_PAR13  		//  Moeda
	
	cTMoeda   := If( !Empty(MV_PAR13) .And. MV_PAR13=2, "US$", "KZ")
	cDtEmissa := Transform( dToC(cDtEm), "@R 99/99" ) + "/" + cValToChar(Year(cDtEm ))
	
	For nReg:=1 to Len(cSit)
		cSitQuery += "'"+Subs(cSit,nReg,1)+"'"
		If ( nReg+1 ) <= Len(cSit)
			cSitQuery += "," 
		Endif
	Next nReg    
		
	For nReg:=1 to Len(cCat)
		cCatQuery += "'"+Subs(cCat,nReg,1)+"'"
		If ( nReg+1 ) <= Len(cCat)
			cCatQuery += "," 
		Endif
	Next nReg 

	cAliasSra 	:= "QrySRA"
	cQuerySra	:= "SELECT * FROM "	+ RetSqlName( "SRA" ) + " SRA1 "
	cQuerySra	+= " Where RA_FILIAL>= '"	+ cFilDe	+"' "
	cQuerySra	+= "AND   RA_FILIAL	<= '"	+ cFilAt	+"' "
	cQuerySra	+= "AND   RA_MAT	>= '"	+ cMatDe	+"' "
	cQuerySra	+= "AND   RA_MAT	<= '"	+ cMatAt	+"' "
	cQuerySra	+= "AND   RA_CC		>= '"	+ cCCDe 	+"' "
	cQuerySra	+= "AND   RA_CC		<= '"	+ cCCAt 	+"' "
	cQuerySra	+= "AND   RA_SITFOLH IN ("	+ cSitQuery	+") "
	cQuerySra	+= "AND   RA_CATFUNC IN ("	+ cCatQuery	+") "				
	
	If nNac == 1
		cQuerySra += "AND   RA_NACIONA = 204 "
	ElseIf nNac == 2
		cQuerySra += "AND   RA_NACIONA <> 204 "
	EndIf
	
	If TcSrvType() == "AS/400"
		cQuerySra += "AND SRA1.@DELETED@ = ' ' "
	Else
		cQuerySra += "AND SRA1.D_E_L_E_T_ = ' ' "
	Endif        
	
	IF Select(cAliasSra) > 0 
		(cAliasSra)->( dbCloseArea() )
	Endif
	
	cQuery 		:= ChangeQuery(cQuerySra)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuerySra),cAliasSra)
	
	ProcRegua((cAliasSra)->(RecCount())) 
	
	dbSelectArea(cAliasSra)
	(cAliasSra)->( dbgotop() )  
	
	fInfo(@aInfo, (cAliasSra)->RA_FILIAL)
	cFilAtu := (cAliasSra)->RA_FILIAL
	
   	oPrint 	:= TMSPrinter():New(STR0001)
	oPrint:SetPortrait()	
	
	oFont10 := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
	oFont10n:= TFont():New("Courier New",10,10,,.T.,,,,.T.,.F.)
	oFont12n:= TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.)
	oFont12 := TFont():New("Courier New",12,12,,.F.,,,,.T.,.F.)
	oFont13n:= TFont():New("Courier New",13,13,,.T.,,,,.T.,.F.)
	oFont14n:= TFont():New("Courier New",14,14,,.T.,,,,.T.,.F.)
	
	oPrint:StartPage()   
	
	oPrint:SayBitmap(25 ,50 , cPathPict , 140 , 140 ) 
	oPrint:say (070, 0050, aInfo[3] ,oFont13n)
	oPrint:say (160, 0050, STR0001 + " - " + MesExtenso(cPMes) + "/" + cPAno, oFont14n)
	oPrint:say (250, 0050, "Data de emissão: " + cDtEmissa, oFont10)  
	oPrint:say (250, 1300, "Valores em " + cTMoeda, oFont10)
	oPrint:say (250, 2100, "Página: " + cValToChar(nNumPg), oFont10)
	
	oPrint:line(290, 0035, 290 ,nColMax) 				 	//Linha Horizontal

	oPrint:say (350, 0050, STR0004,				oFont10n)	//Funcionario (Matricula)
	oPrint:say (350, 0300, STR0005,				oFont10n)	//Nome
	oPrint:say (350, 1300, "Valor Colectável",	oFont10n)	//Valor Colectavel (Salario)
	oPrint:say (350, 1700, STR0007,				oFont10n)	//Liquidado
	oPrint:say (350, 2100, "Taxa Média",		oFont10n)	//Taxa Media	
		
	While (cAliasSra)->( !eof() ) 
               
		If cFilAtu # (cAliasSra)->RA_FILIAL
			fInfo(@aInfo, (cAliasSra)->RA_FILIAL)
			cFilAtu := (cAliasSra)->RA_FILIAL
		EndIf
         
 		IncProc((cAliasSra)->RA_FILIAL+" - "+(cAliasSra)->RA_MAT+" - "+(cAliasSra)->RA_NOME)
        
 		nValorIRT := 0
 		nBaseIrt  := 0
 
		cAlias := fBuscaDesc( (cAliasSra)->RA_FILIAL , (cAliasSra)->RA_MAT ,  cPer , cNPG , "FOL" )   		  
 		
 		While (cAlias)->(!eof())
 		
 		    IF (cAlias)->RD_PD == FGETCODFOL("0066")    
	 		    nValorIRT += (cAlias)->RD_VALOR
	 		ELSEIF (cAlias)->RD_PD == FGETCODFOL("0067")
	 			nValorIRT += (cAlias)->RD_VALOR
	 		ELSEIF (cAlias)->RD_PD == FGETCODFOL("0071")
	 			nValorIRT += (cAlias)->RD_VALOR
	 		ELSEIF (cAlias)->RD_PD == FGETCODFOL("0015")
	 			nBaseIrt :=  (cAlias)->RD_VALOR
	 		ENDIF
	 		
	 		(cAlias)->(dbskip())
	 	Enddo              		
 		
 		IF ( nValorIRT > 0 .or. nBaseIrt > 0 )
           
	 		oPrint:say (400+nAlt ,050  , (cAliasSra)->RA_MAT                                           ,oFont12)			
	 		oPrint:say (400+nAlt ,300  , (cAliasSra)->RA_NOME                                          ,oFont12)			
	 		oPrint:say (400+nAlt ,1300 , Transform(   nBaseIrt                     , "@E 999,999.99")  ,oFont12)			
			oPrint:say (400+nAlt ,1700 , Transform(   nValorIRT                    , "@E 999,999.99")  ,oFont12)				
			oPrint:say (400+nAlt ,2050 , Transform( ( nValorIRT / nBaseIrt ) * 100 , "@E 999,999.99")  ,oFont12)			 					
	 	    
		 	nSaltot += nBaseIrt
		 	nValtot += nValorIRT
		 	
		 	nAlt    += 50	
 		Endif
 		 		
 		(cAliasSra)->( dbskip() )
 		
 	 	IF (400+nAlt) >= nLinMax 
 	 	    
			oPrint:EndPage()			        
			nAlt 	:= 0
			nNumPg	+= 1
			
			oPrint:SayBitmap(25 ,50 , cPathPict , 140 , 140 ) 
			oPrint:say (070, 0050, aInfo[3] ,oFont13n)
			oPrint:say (160, 0050, STR0001 + " - " + MesExtenso(cPMes) + "/" + cPAno, oFont14n)
			oPrint:say (250, 0050, "Data de emissão: " + cDtEmissa, oFont10)
			oPrint:say (250, 1300, "Valores em " + cTMoeda, oFont10)
			oPrint:say (250, 2100, "Página: " + cValToChar(nNumPg), oFont10)

			oPrint:line(290, 0035, 290 ,nColMax) 				 	//Linha Horizontal
			
			oPrint:say (350, 0050, STR0004,				oFont10n)	//Funcionario (Matricula)
			oPrint:say (350, 0300, STR0005,				oFont10n)	//Nome
			oPrint:say (350, 1300, "Valor Colectável",	oFont10n)	//Valor Colectavel (Salario)
			oPrint:say (350, 1700, STR0007,				oFont10n)	//Liquidado
			oPrint:say (350, 2100, "Taxa Média",		oFont10n)	//Taxa Media
			
		Elseif (cAliasSra)->(eof())
 	 	   	oPrint:line( 450+nAlt ,035   , 450+nAlt , nColMax) 					 	 	//Linha Horizontal	
		 	oPrint:say ( 500+nAlt ,050   , STR0009  , oFont12n)			
		 	oPrint:say ( 500+nAlt ,1240  , Transform( nSaltot , "@E 999,999,999.99") ,oFont12)		
		 	oPrint:say ( 500+nAlt ,1640  , Transform( nValtot , "@E 999,999,999.99") ,oFont12)			
			oPrint:EndPage()			
		Endif                 
 		
	Enddo 
 				
	oPrint:EndPage()
	
	oPrint:Preview() 
Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSx1    ³ Autor ³ Tiago Malta        ³ Data ³08/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta SX1                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Folha Angola                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/        
Static Function  AjustaSx1()

Local   cPerg    := "GPER901"
Local   aRegs    := {}
Local   aHelp    := {}
Local   aHelpE   := {}
Local   aHelpI   := {}
Local   cHelp    := ""
Local 	nSizeFil := 2

	If FindFunction("FWSizeFilial")
		nSizeFil := FWSizeFilial()
	EndIf

	aHelp	:= {"Informe ou selecione o código ",;
				"da filial para filtrar",;
				"os dados do relatório.        " }  
				
	aHelpE	:= {"Digite o elija el codigo de la ",;
				"sucursal para el filtro ",;
				"de los datos del informe.       " }
	             
	aHelpI	:= {"Inform or select the ",;
				"branch code to filter the   ",;
				"report data.                " } 

	Aadd(aRegs,{cPerg,"01","Filial De  ?                  ","¿De Sucursal ?                ","From Branch ?                 ","mv_ch1","C",nSizeFil,0,0,"G","             ","mv_par01","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","XM0   ","S","   ",aHelp,aHelpI,aHelpE,cHelp})
	Aadd(aRegs,{cPerg,"02","Filial Até  ?                 ","¿A Sucursal ?                 ","To Branch ?                   ","mv_ch2","C",nSizeFil,0,0,"G","NaoVazio()   ","mv_par02","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","XM0   ","S","   ",aHelp,aHelpI,aHelpE,cHelp})
	
	aHelp	:= {"Informe ou selecione o código ",;
				"da matricula para     ",;
				"filtrar os dados do relatório." }  
				
	aHelpE	:= {"Digite o elija el codigo de la ",;
				"matricula para el filtro ",;
				"de los datos del informe.       " }
	             
	aHelpI	:= {"Inform or select the ",;
				"branch code to filter the report",;
				"data.                           " } 
				
	Aadd(aRegs,{cPerg,"03","Matricula De  ?               ","¿De Matricula ?               ","From Registration ?           ","mv_ch3","C",06,0,0,"G","             ","mv_par03","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","SRA   ","S","   ",aHelp,aHelpI,aHelpE,cHelp})	
	Aadd(aRegs,{cPerg,"04","Matricula Até  ?              ","¿A Matricula ?                ","To Registration ?             ","mv_ch4","C",06,0,0,"G","NaoVazio()   ","mv_par04","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","SRA   ","S","   ",aHelp,aHelpI,aHelpE,cHelp})

	aHelp	:= {"Informe ou selecione o código ",;
				"do centro de custo para",;
				"filtrar os dados do relatório." }  
				
	aHelpE	:= {"Digite o elija el codigo del ",;
				"centro de costo para  ",;
				"filtro de los datos del informe." }
	             
	aHelpI	:= {"Inform or select the   ",;
				"cost center code to filter the",;
				"report data.                  " } 
	
	Aadd(aRegs,{cPerg,"05","Centro de Custo De  ?         ","¿De Centro de Costo ?         ","From Cost Center ?            ","mv_ch5","C",09,0,0,"G","             ","mv_par05","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","CTT   ","S","004",aHelp,aHelpI,aHelpE,cHelp})	
	Aadd(aRegs,{cPerg,"06","Centro de Custo Até  ?        ","¿A Centro de Costo ?          ","To Cost Center ?              ","mv_ch6","C",09,0,0,"G","NaoVazio()   ","mv_par06","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","CTT   ","S","004",aHelp,aHelpI,aHelpE,cHelp})
   
	Aadd(aRegs,{cPerg,"07","Situacoes a Imp. ?"    ,"¿Situaciones a Imp. ?"                ,"Status To Print ?"              ,"mv_ch7","C", 5,0,0,"G","fSituacao" ,"mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","","S",aHelp,aHelpE,aHelpI,".RHSITUA."})
	Aadd(aRegs,{cPerg,"08","Categorias a Imp. ?"   ,"¿Categorias a Imp. ?"                  ,"Categories To Print ?"          ,"mv_ch8","C",15,0,0,"G","fCategoria","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","","S",aHelp,aHelpE,aHelpI,".RHCATEG."})


	aHelp := {	"Informe o Período que deseja ",;
				"considerar para impressão do ",;
				"relatório, no formato AAAAMM." }
	aHelpE:= {	"Informe periodo, en formato AAAAMM, ",;
				"que desea considerar para impresion ",;
				"del informe." }
	aHelpI:= {	"Enter the Period to be considered for ",;
				"printing the report, in the format ",;
				"AAAAMM." }
	cHelp := ".RHPERPAG."
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 

	Aadd(aRegs,{cPerg,"09" ,"Período ?"       ,"¿Periodo ?"     ,"Period?"      ,"MV_CH9" ,"C"  ,6      ,0     ,0     ,"G"  ,"PagRot('20','21')","MV_PAR09",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCH",""    ,"S"  ,""      ,""       ,""      ,cHelp})


	aHelp := {	"Informe o Número do Pagamento que ",;
				"deseja considerar para impressão do ",;
				"relatório." }
	aHelpE:= {	"Informe el Numero Pago que desea ",;
				"considerar para impresion del informe." }
	aHelpI:= {	"Enter the Payment Number to be considered ",;
				"for printing the report." }
	cHelp := ".RHNUMPAG."
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 

	Aadd(aRegs,{cPerg,"10" ,"Número Pagamento ?","¿Numero Pago ?" ,"Numero Pagamento?" ,"MV_CHA","C" ,2      ,0     ,0     ,"G"  ,""   ,"MV_PAR10",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCH01",""    ,"S"  ,""      ,""       ,""      ,cHelp})                                                                                         	
	    
	aHelp 	:= {	"Informe a Nacionalidade. " }
	
	aHelpE	:= {	"Informe la nacionalidad. " }
	
   	aHelpI	:= {	"Enter nationality. "} 
	
	cHelp := ".GPR90111."
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
	
	//          "X1_GRUPO"	,"X1_ORDEM"	,"X1_PERGUNT"		,"X1_PERSPA"		,"X1_PERENG"			,"X1_VARIAVL"	,"X1_TIPO"	,"X1_TAMANHO"	,"X1_DECIMAL"	,"X1_PRESEL"	,"X1_GSC"	,"X1_VALID"			,"X1_VAR01"	,"X1_DEF01"			,"X1_DEFSPA1"	,"X1_DEFENG1"	,"X1_CNT01"	,"X1_VAR02"	,"X1_DEF02"			,"X1_DEFSPA2"		,"X1_DEFENG2"   ,"X1_CNT02"	,"X1_VAR03"	,"X1_DEF03"			,"X1_DEFSPA3"		,"X1_DEFENG3"		,"X1_CNT03"	,"X1_VAR04"	,"X1_DEF04"	,"X1_DEFSPA4"	,"X1_DEFENG4"	,"X1_CNT04"	,"X1_VAR05"	,"X1_DEF05"	,"X1_DEFSPA5"	,"X1_DEFENG5"	,"X1_CNT05"	,"X1_F3"	,"X1_GRPSXG","X1_PYME"	AHELPPOR	,AHELPENG	,AHELPSPA	,"X1_HELP" }
	Aadd(aRegs,{cPerg	,"11"		,"Nacionalidade?"	,"¿Nacionalidad?"	,"Nationality?"		,"MV_CHB"		,"N"		, 1				,0				, 3				,"C"		,"NaoVazio()      "	,"MV_PAR11"	,"Nacional" 		,"Nacional"		,"National"		,""			,""			,"Estrangeiro"		,"Extranjero"   	,"Foreigner"	,""			,""			,"Ambos"			,"Ambos"			,"Both"				,""			,""			,""			,""		   		,""				,""			,""			,""			,""				,""				,""			,""			,""			,"S"		,""			,""			,""			,".GPR90111."})


	aHelp 	:= {	"Informe a Data de Emissao do relatorio." }
	cHelp := ".GPR90112."
	PutSX1Help("P"+cHelp,aHelp,aHelp,aHelp,.T.)

	aHelp 	:= {	"Informe a Moeda que sera impressa no   ",;
					"Relatorio." }
	cHelp := ".GPR90113."
	PutSX1Help("P"+cHelp,aHelp,aHelp,aHelp,.T.)
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³             Grupo		Ordem	Perg.Port.				Perg.Esp.				Perg.Ingles				Variavel	Tipo	Tamanho		Decimal	Presel	GSC		Valid			Var01			Def01             		DefSPA1           	DefEng1				Cnt01	Var02	Def02			DefSpa2				DefEng2	        	Cnt02	Var03    Def03	DefSpa3    DefEng3    	Cnt03     Var04		Def04	DefSpa4     DefEng4	Cnt04		Var05     Def05   DefSpa5    DefEng5    Cnt05  	  XF3      GrgSxg    cPyme    aHelpPor    	aHelpEng	aHelpSpa   	cHelp 	        ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
	Aadd( aRegs,{ cPerg,	'12',	"Data de Emissao?",		"¿Data de Emissao?",	"Data de Emissao?",		"MV_CHC",	"D",	8,			0,		0,		"G",	"NaoVazio()",	"MV_PAR12",		""             	  		,    ""            	,    ""   	   	 	,""   	,""  	,""            	,   ""           	,""   	    		,""   	,""  	,""    	,""      , ""    ,   	""   	,  ""   	,""  , 	""        , ""    	,""    ,   ""   ,   ""   ,    ""    ,    ""    ,   ""   ,  	  ""  ,     ""   ,   "S"   ,  {}       	,   {}       	, {}       	,".GPR90112." } )
	Aadd( aRegs,{ cPerg,	'13',	"Nome da Moeda?",		"¿Nome da Moeda?",		"Nome da Moeda?",		"MV_CHD",	"C",	1,			0,		1,		"C",	"",				"MV_PAR12",		"Kwanza"       	  		,    "Kwanza"      	,    "Kwanza"  	 	,""   	,""  	,"Dolar"       	,   "Dolar"       	,"Dolar"     		,""   	,""  	,""    	,""      , ""    ,   	""   	,  ""   	,""  , 	""        , ""    	,""    ,   ""   ,   ""   ,    ""    ,    ""    ,   ""   ,  	  ""  ,     ""   ,   "S"   ,  {}       	,   {}       	, {}       	,".GPR90113." } )
	
ValidPerg(aRegs,cPerg,.T.)

Return() 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fBuscaDesc ºAutor ³Tiago Malta         º Data ³  03/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função que busca valores do acumulado                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fBuscaDesc( cFil , cMat ,  cPer , cNPG , cRot )

Local cQuery	:= "" 
Local cAliasSRD := "" 

	cAliasSRD 	:= "QrySRD"
	cQuery 		:= "SELECT RD_DATARQ, RD_MAT,RD_PD, RD_VALOR, RD_HORAS "
	cQuery 		+= "FROM "	+ RetSqlName( "SRD" )	+ " SRD1 "
	cQuery 		+= "Where RD_FILIAL	= '"	+ cFil	+"' "
	cQuery 		+= "AND   RD_MAT	= '"	+ cMat	+"' "  
	cQuery 		+= "AND   RD_PERIODO= '"	+ cPer	+"' "  
	cQuery 		+= "AND   RD_SEMANA	= '"	+ cNPG	+"' "  
	cQuery 		+= "AND   RD_ROTEIR	= '"	+ cRot	+"' "  

	If TcSrvType() == "AS/400"
		cQuery += "AND SRD1.@DELETED@ = ' ' "
	Else
		cQuery += "AND SRD1.D_E_L_E_T_ = ' ' "
	Endif	    
	IF Select(cAliasSRD) > 0 
		(cAliasSRD)->( dbCloseArea() )
	Endif		
	cQuery 		:= ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSRD)
	
	dbSelectArea(cAliasSRD)
	(cAliasSRD)->(dbgotop())

Return(cAliasSRD)
