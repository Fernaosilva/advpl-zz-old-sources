#INCLUDE "PROTHEUS.CH"              
#INCLUDE "GPER870.CH"   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPER870  ³ Autor ³ Abel Ribeiro            ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Este programa tem a finalidade de imprimir os dados para o   ³±±
±±³			 ³ formulario de Certificacao e Ingressos e retencao (DIAN)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±±±±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data   ³ BOPS / FNC     ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ademar Jr.   ³08/08/11³00000020223/2011³-COL-Implementado mensagem pra quando nao ³±±
±±³             ³        ³Chamado TDMMLG  ³     existir o arquivo DIAN.BMP no System.³±±
±±³Ademar Jr.   ³13/03/13³Chamado: TERGCP ³-COL-Ajustes no LayOut de impressao.      ³±±
±±³Alfredo Med. ³22/11/13³Prj.:COL11.8_RH ³-COL-Agregó Sucursal Matriz, se actualizo ³±±
±±³             ³        ³Req.:239714     ³ el Tipo Doc, Período de Certificación    ³±±
±±³             ³        ³                ³ y Código de Depto. y alineación de datos ³±± 
±±³Alfredo Med. ³20/01/14³Prj.:COL11.8_RH ³-COL-Se Adiciona el CC o NIT del          ³±±
±±³             ³        ³Req.:239714     ³ Dependiente (RB_CIC) y el Número de      ³±±
±±³             ³        ³                ³ Formulario (Consecutivo)                 ³±± 
±±³Alfredo Med. ³21/01/14³Prj.:COL11.8_RH ³-COL- Toma como referencia de NIT el      ³±±
±±³             ³        ³Req.:239714     ³ campo RA_RG, en vez de RA_CIC. Inicializa³±±  
±±³             ³        ³                ³ variables de los Conceptos y Datos de    ³±± 
±±³             ³        ³                ³ Cargo del asalariado.                    ³±±
±±³Alfredo Med. ³27/01/14³Prj.:COL11.8_RH ³-COL- Se agregó el filtro RGO_NIF=RA_RG   ³±±
±±³             ³        ³Req.:239714     ³ al query principal                       ³±±              
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPER870() 

Private cDtIni		    := cTod("")  
Private cDtFim		    := cTod("")
Private nLinImp			:= 0 	//Contador para linha impressa e tambem para verificar se existe o indice do array
Private aAno			:= {}  //Array que contem os anos 
Private oPrint          	   //Objeto de impressao
Private aInfo	    	:= {} 
Private cArquivo    	:= "DIAN.bmp"     //Nome do arquivo Bitmap que sera impresso na primeira pagina
Private nLastKey  		:= 0  
Private cPerg			:= "GPR870" 
Private cTit    		:= OemToAnsi(STR0006)			//"Certificado de Ingresos e Retencao"
Private cDesc1 		    := STR0007		//Ingressos e Retencao
Private cDesc2 		    := STR0008		//"Ser  impresso de acordo com os parametros solicitados pelo"
Private cDesc3 		    := STR0009		//"usu rio."
Private nTamanho		:= "M"  
Private aReturn         := {"",1,"", 2, 1, 1, "",1 }
Private lMostrar        := .F. //Variavel que sera testada para mostrar ou nao o preview do relatorio caso tenha dados.
Private lQuery		    := .F. 
Private cFilDe	   	    := ""     //Filial DE
Private cFilAte		    := ""     //Filial Ate
Private cCcDe           := ""     //Centro de Custo de 
Private cCcAte          := ""     //Centro de Custo ate
Private cMatDe          := ""     //Matricula de 
Private cMatAte         := ""     //Matricula ate
Private cNomede	        := ""     //Nome de 
Private cNomeAte        := ""     //Nome ate
Private cSit            := ""     //Situacao
Private cCat            := ""     //Categoria
Private cFilMtrz        := ""     //Filial Matriz
Private cAcessaSRA	    := &( " { || " + ChkRH( "GPER870" , "SRA" , "2" ) + " } " ) 
Private cAno  		    := "" 	//Variavel utilizada para facilitar a verificacao do ano
Private cString		    := "SRA"	 
Private wnrel			:="GPER870"      //Nome Default do relatorio em Disco   
Private cObs			:= "" 

Private cSitQuery 	    := ""   
Private cCatQuery		:= ""  
Private nSalar   		:= 0
Private nValCesan		:= 0
Private nValEPS	 	    := 0
Private nValAFC		    := 0
Private nValAFP		    := 0
Private nValIR   		:= 0
Private nGasRepr		:= 0

Private nPensaJub		:= 0
Private nOutrIngr		:= 0
Private nTotIngrBru  	:= 0
Private nArrendRec     	:= 0
Private nHonorRec  	    := 0
Private nRendFinRec  	:= 0
Private nAtFixoRec  	:= 0
Private nLotRec    	    := 0
Private nOutrosRec     	:= 0 

Private nTotVlReceb  	:= 0
Private nTotVlRetido  	:= 0
Private nTotRetenAno  	:= 0

Private nArrendRet     	:= 0
Private nHonorRet  	    := 0
Private nRendFinRet  	:= 0
Private nAtFixoRet  	:= 0
Private nLotRet    	    := 0
Private nOutrosRet    	:= 0 
Private aDep            := {}  
Private aBensPatr       := {}
Private m_graupar 	    := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o arquivo .BMP existe no System                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File(cArquivo)
	MsgAlert(OemToAnsi(STR0013)+cArquivo)	//-"Arquivo não encontrado -> "
	Return
EndIf

If nLastKey == 27       
	Return
Endif

oPrint := TMSPrinter():New(STR0003) //Relatorio

If ! oPrint:IsPrinterActive() 
	oPrint:Setup()			//-- Seleciona a impressora	
	If ! oPrint:IsPrinterActive()	
		MsgAlert( OemToAnsi(STR0002), OemToAnsi(STR0001)) //Verifique a configuracao da impressora! ## Atencao 
		Return(Nil)
	Endif
Endif

oPrint:SetPortrait()                                     //Impressao em Modo Retrato

oFont06	:= TFont():New("Times New Roman",,06,,.F.,,,,.T.,.F.)
oFont08	:= TFont():New("Times New Roman",,08,,.F.,,,,.T.,.F.)
oFont09	:= TFont():New("Times New Roman",,09,,.F.,,,,.T.,.F.)
oFont10	:= TFont():New("Times New Roman",,10,,.F.,,,,.T.,.F.)
oFont10n	:= TFont():New("Times New Roman",,10,,.T.,,,,.T.,.F.)
oFont11	:= TFont():New("Times New Roman",,11,,.F.,,,,.T.,.F.)
oFont11n	:= TFont():New("Times New Roman",,11,,.T.,,,,.T.,.F.)
oFont12	:= TFont():New("Times New Roman",,12,,.T.,,,,.T.,.F.)
oFont10a:= TFont():New("Arial",,10,,.F.,,,,.T.,.F.)

If nLastKey == 27       
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)    

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Envia controle para a funcao SETPRINT                        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
wnrel:=SetPrint(cString,wnrel,cPerg,@cTit,cDesc1,cDesc2,cDesc3,.F.,,,nTamanho) 

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregando variaveis mv_par?? para Variaveis do Sistema.	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilDe		:= MV_PAR01             //Filial de 
cFilAte		:= MV_PAR02             //Filial Ate
cCcDe		:= MV_PAR03             //C.Custo de
cCcAte		:= MV_PAR04             //C.Custo Ate
cMatDe		:= MV_PAR05             //Matricula Inicial
cMatAte		:= MV_PAR06             //Matricula Final
cNomDe		:= MV_PAR07             //Nome Inicial Inicial
cNomAte		:= MV_PAR08             //Nome Final
cSit 		:= MV_PAR09             //Situação
cCat		:= MV_PAR10             //Categoria
cAno        := MV_PAR11             //Ano Base
cFilMtrz	:=  MV_PAR12             //Sucursal Matriz
dDtIni		:= CTOD("01/01/"+cAno)   //Periodo Inicial da Certificacao
dDtFim		:= CTOD("31/12/"+cANO)   //Periodo Final da Certificacao

RptStatus( {|lEnd|Imprime()},STR0006)
//	RptStatus( { |lEnd| GP690Prn(, cString ) }, Titulo ) 
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Imprime       ³ Autor ³ Abel Ribeiro            ³ Data ³03/02/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Este programa tem a finalidade de imprimir os dados para o        ³±±
±±³			 ³ formulario de Certificado de ingressos e Retencao                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Imprime()                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Localizado Colombia                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data     ³ BOPS ³  Motivo da Alteracao                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³          ³      ³										         ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Imprime()
 
//Local nPos	:= 0  
Local nS	 	:= 0   
Local nCont    
Local nAUX01	:= 0
Local nAUX01d	:= 0
private nConsec	:= 1

   
#IFDEF TOP
	dbSelectArea("RGO")
	//-- Modifica variaveis para a Query
	For nCont:=1 to Len(cSit)
		cSitQuery += "'"+Subs(cSit,nCont,1)+"'"
		If ( nCont+1 ) <= Len(cSit)
			cSitQuery += ","
		Endif
	Next nCont
	
	cCatQuery := ""
	For nCont:=1 to Len(cCat)
		cCatQuery += "'"+Subs(cCat,nCont,1)+"'"
		If ( nCont+1 ) <= Len(cCat)
			cCatQuery += ","
		Endif
	Next nCont
	
	lQuery	:= .T.

	aStru 	:= RGO->(dbStruct())
                      
    cQUERY := "SELECT DISTINCT RA_FILIAL,RA_MAT,RA_TPCIC,RA_CIC,RA_CATFUNC,RA_CC,RA_NOME,RA_ESTADO,RA_MUNICIP,RA_CEP,RA_PRISOBR,RA_SECSOBR,RA_PRINOME,RA_SECNOME,RGO_NIF,"
    cQUERY += "	RGO_TIPREN,RGO_ANO,RGO_LOCREN,RGO_VLRREN,RGO_VLRRET, RA_ADMISSA, RA_DEMISSA, RA_SITFOLH, RA_RG  "
    cQUERY += " FROM " + RetSqlName("RGO") + " RGO "
    cQUERY += " INNER JOIN " + RetSqlName("SRA") + " SRA ON "
	cQUERY += " RGO_FILIAL=RA_FILIAL " 
	cQUERY += " AND RGO_MAT=RA_MAT "
	cQUERY += " AND RGO_NIF=RA_RG "
	cQUERY += " AND RGO_ANO='"+cANO+"'" 
	cQuery += " AND RA_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' " 
	cQUERY += " AND RA_CC   BETWEEN '"+cCCDe+"' AND '"+cCCAte+"' " 
	cQuery += " AND RA_MAT  BETWEEN '"+cMatDe+"' AND '"+cMatAte+"' " 
	cQuery += " AND RA_NOME BETWEEN '"+cNomDe+"' AND '"+cNomAte+"' " 
    cQuery += " AND RA_SITFOLH IN ("   + Upper(cSitQuery)    + ") AND "
    cquery += " RA_CATFUNC IN ("   + Upper(cCatQuery)    + ") AND "
	cQUERY += " SRA.D_E_L_E_T_='' "
	cQUERY += " WHERE RGO.D_E_L_E_T_='' "
	cQuery += "	ORDER BY RA_FILIAL,RA_MAT,RGO_NIF,RGO_TIPREN "

	cQuery := ChangeQuery(cQuery)
	
	SRA->( dbCloseArea() ) //Fecha o SRA para uso da Query
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery ),"RGO9",.F.,.T.)
	TCSetField("RGO9","RA_ADMISSA","D") // Formato de fecha
	TCSetField("RGO9","RA_DEMISSA","D") // Formato de fecha
	For nS := 1 To Len(aStru)
		If ( aStru[nS][2] <> "C" )
			TcSetField("RGO9",aStru[nS][1],aStru[nS][2],aStru[nS][3],aStru[nS][4])
		EndIf
	Next nS  
	cQrySRA:= "RGO9"
#Else      
	dbSelectArea("SRA")  
	cQrySRA:= "SRA"	  
	dbSetOrder(1)
	dbSeek(cFilDe+cMatDe)
#ENDIF

DbSelectArea(cQrySRA) 
ProcRegua((cQrySRA)->(RecCount()))   
DbGotop()    
		 
SetRegua(1)                             

cMat    := (cQrySRA)->RA_MAT
	                            
While (cQrySRA)->( !Eof() )                       

    IncRegua()

	If !lQuery
		If	((cQrySRA)->RA_FILIAL  < cFilDe) .Or. ((cQrySRA)->RA_FILIAL   > cFilAte) .Or. ;
			((cQrySRA)->RA_CC      < cCcDe ) .Or. ((cQrySRA)->RA_CC       > cCcAte ) .Or. ;
			((cQrySRA)->RA_MAT     < cMatDe) .Or. ((cQrySRA)->RA_MAT      > cMatAte) .Or. ;
			((cQrySRA)->RA_NOME    < cNomDe) .Or. ((cQrySRA)->RA_NOME     > cNomAte)
			(cQrySRA)->(dbSkip()) 
			Loop
		EndIf 
		
		If !((cQrySRA)->RA_SITFOLH $ cSit) .Or. !((cQrySRA)->RA_CATFUNC $ cCat)
				(cQrySRA)->(dbSkip()) 
			Loop
		EndIf
	Endif
		
	If  !((cQrySRA)->RA_FILIAL $ fValidFil()) .Or. !Eval(cAcessaSRA)
		(cQrySRA)->(dbSkip()) 
		Loop
	EndIf 	

	cFil    := (cQrySRA)->RA_FILIAL

	cCC     := (cQrySRA)->RA_CC
	//cTipDoc := (cQrySRA)->RA_TPCIC
	
	If (cQrySRA)->RA_ADMISSA > DDTINI
		DDTINI := (cQrySRA)->RA_ADMISSA
	EndIf
	
	If (cQrySRA)->RA_SITFOLH="D" .And. (cQrySRA)->RA_DEMISSA >= DDTINI .And. (cQrySRA)->RA_DEMISSA <= DDTFIM
		DDTFIM := (cQrySRA)->RA_DEMISSA
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                                                                      	³
//³FPOSTAB																			³
//³Parametros³cCodTab 	= Codigo da tabela                         	 	³
//³          ³uCOnt1  	= Conteudo1 para comparacao			            	³
//³          ³cOper1    	= Operador 1 para comparacao                    	³
//³          ³nColTab1 	= Numero da Coluna1 para comparacao             	³
//³                                                                      	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	NAUX01  := FPOSTAB("S022",(cQrySRA)->RA_TPCIC,"=",4)
	NAUX01d := FPOSTAB("S010",(cQrySRA)->RA_FILIAL, "=", 1,) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                                                                      	³
//³FTABELA																			³
//³Parametros³cCodTab 	= Codigo da tabela                         	   	³
//³          ³nLinhaTab  	= Linha a ser retornada                    	³
//³          ³nColTab 	= Coluna a Ser Retornada    						³
//³                                                                      	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cTipDoc := If(NAUX01 <> 0, FTABELA("S022", NAUX01,6)," ")
	If NAUX01d == 0 .Or. NAUX01d == NIL
		NAUX01d := 1
	EndIf
	cCodDep := FTABELA("S010",NAUX01d,8) 
	
	cPriApel:= PADR((cQrySRA)->RA_PRISOBR, 15)
	cSegApel:= PADR((cQrySRA)->RA_SECSOBR, 15)
	cPriNom := PADR((cQrySRA)->RA_PRINOME, 15)
	cSegNom := PADR((cQrySRA)->RA_SECNOME, 15)
	//cNumDoc := (cQrySRA)->RA_CIC
	cNumDoc	 := (cQrySRA)->RA_RG 
    //cCodDep  := (cQrySRA)->RA_ESTADO
    //cCodMun  := (cQrySRA)->RA_MUNICIP
    
    // Obtiene Informacion de la tabla SM0
	If !fInfo(@aInfo,cFilMtrz)
		Exit
	Endif
	
    cNIT	  := PADR(aInfo[8]  ,14) //Pega o CNPJ da Empresa
	cRazao   := PADR(aInfo[3]  ,40) //Razón Social
	cCidade  := PADR(aInfo[5]  ,30) //Lugar - Ciudad
	cCodMun  := aInfo[19] 			//Cod. Municipio
	
	
    cMat	  := (cQrySRA)->RA_MAT  
   
 
 nSalar			:= 0
 nvalCesan		:= 0
 nGasRepr		:= 0
 nPensaJub		:= 0
 nOutrIngr		:= 0
 nValEPS		:= 0
 nValAFP		:= 0
 nValAFC		:= 0
 nValIR			:= 0
 nArrendRec	:= 0
 nArrendRet	:= 0
 nHonorRec		:= 0
 nHonorRet		:= 0
 nRendFinRec	:= 0
 nRendFinRet	:= 0	
 nAtFixoRec	:= 0
 nAtFixoRet	:= 0	
 nLotRec		:= 0
 nLOtRet 		:= 0 	
 nOutrosRec	:= 0
 nOutrosRet	:= 0				
    
    While (cQrySRA)->( !Eof() ) .AND. (cQrySRA)->RA_MAT == cMat .and. (cQrySRA)->RA_RG  == cNumDoc
       	IF (cQrySRA)->RGO_TIPREN == "A "
		    nSalar := (cQrySRA)->RGO_VLRREN			 									         //Salario                                         
		ELSEIF (cQrySRA)->RGO_TIPREN == "B "
		       nvalCesan:= (cQrySRA)->RGO_VLRREN												 //Valor Cesantias e intereses cesantias
		ELSEIF (cQrySRA)->RGO_TIPREN == "C "
		       nGasRepr := (cQrySRA)->RGO_VLRREN												 //Gastos Representacion
		ELSEIF (cQrySRA)->RGO_TIPREN == "D "
		       nPensaJub := (cQrySRA)->RGO_VLRREN												 //Pensao jubilacion
		ELSEIF (cQrySRA)->RGO_TIPREN == "E "                          
		       nOutrIngr := (cQrySRA)->RGO_VLRREN												 //Outros Ingressos
		ELSEIF (cQrySRA)->RGO_TIPREN == "F "
		       nValEPS := (cQrySRA)->RGO_VLRREN		  										     //Aportes obrigatorios por saude
		ELSEIF (cQrySRA)->RGO_TIPREN == "G "
		       nValAFP := (cQrySRA)->RGO_VLRREN				    	   							 //Aportes obligatorios a fondos de pensiones
		ELSEIF (cQrySRA)->RGO_TIPREN == "H "
		       nValAFC := (cQrySRA)->RGO_VLRREN						  			   			     //Aportes voluntarios a fondos de pensao
        ELSEIF (cQrySRA)->RGO_TIPREN == "I "
		       nValIR := (cQrySRA)->RGO_VLRRET												     //valor Retido IR
	    ELSEIF (cQrySRA)->RGO_TIPREN == "J "
		       nArrendRec := (cQrySRA)->RGO_VLRREN
		       nArrendRet := (cQrySRA)->RGO_VLRRET												 //arerndamientos
	    ELSEIF (cQrySRA)->RGO_TIPREN == "K "
		       nHonorRec  := (cQrySRA)->RGO_VLRREN
		       nHonorRet  := (cQrySRA)->RGO_VLRRET												 //honorarios, pensoes, comissao
        ELSEIF (cQrySRA)->RGO_TIPREN == "L "
		       nRendFinRec := (cQrySRA)->RGO_VLRREN
		       nRendFinRet := (cQrySRA)->RGO_VLRRET											    //Rendimentos financeiros
		ELSEIF (cQrySRA)->RGO_TIPREN == "M "
		       nAtFixoRec := (cQrySRA)->RGO_VLRREN
		       nAtFixoRet := (cQrySRA)->RGO_VLRRET												 //Enajenacion ativos fixo
	    ELSEIF RGO->RGO_TIPREN == "N "
		       nLotRec := (cQrySRA)->RGO_VLRREN
		       nLOtRet := (cQrySRA)->RGO_VLRRET  												 //Loterias, apostas, rifas
		ELSEIF (cQrySRA)->RGO_TIPREN == "O "
		        nOutrosRec := (cQrySRA)->RGO_VLRREN
		        nOutrosRet := (cQrySRA)->RGO_VLRRET												 //Outros Recebimentos
		ENDIF
        
	    nTotIngrBru := (nSalar + nvalCesan + nGasRepr + nPensaJub + nOutrIngr)   //Salario+Valor Censantias+Gastos Presentacao+Pensao+Outros Ingresos
	    nTotVlReceb := (nArrendRec+nHonorRec+nRendFinRec+nAtFixoRec+nLotRec+nOutrosRec)    //Arrendamentos Rec+ Horanorarios REc + Intereses Rend.Financeiros Rec +Ativo Fixo Rec +Loterias,Rifas, apuestas REC
	    nTotVlRetido:= (nArrendRet+nHonorRet+nRendFinRet+nAtFixoRet+nLotRet+nOutrosRet)    //Arrendamentos RET+ Horanorarios RET + Intereses Rend.Financeiros RET +Ativo Fixo RET +Loterias,Rifas, apuestas RET
	    nTotRetenAno:= (nTotVlRetido + nValIR )                                  //Total retencao Ano - 46 + 60
	    lPrint      := .T.

       	nRec := RECNO()
	    (cQrySRA)->(dbSkip(1))   
	ENDDO
    
    fBuscaDep(cMat,cNumdoc,cANO)     //Carrega os Dependentes
    
    fBuscaBens(cMat,cNumdoc,cANO)    //Carrega os BEns do Funcionario
    
    GprImprDIAN()   //Imprime o Certificado             
    nConsec :=nConsec +1
    //(cQrySRA)->(dbSkip(1))          
ENDDO

oPrint:PREVIEW()       //Finaliza a pagina    
                                                                             
(cQrySRA)->( dbCloseArea() )                                                                                                               
Return nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GprImprDian  ³ Autor ³ Abel Ribeiro            ³ Data ³ 10.02.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 	Imprime os dados.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GprImprDian()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data     ³ BOPS ³  Motivo da Alteracao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³          ³      ³									    		³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GprImprDIAN()  

Local nLinha 		:= 0    
Local I,Y		
Private cArquivo := fLoadLogo(@cArquivo)                // Carrega o Arquivo de imagem

oPrint:StartPage()          	                       // Inicia uma nova pagina
	
If File(cArquivo)

    oPrint:SayBitmap(05, 00, cArquivo, 2350, 3350,,.F.) //Tem que estar abaixo do RootPath
		
	oPrint:say(095,1100,TransForm(cAno,"9999"),oFont12)            //Ano Competencia
	oPrint:say(220,1200,str(nConsec),oFont10)            //Consecutivo iniciando en 1
	oPrint:say(340,135,SUBSTR(cNIT,1,1)+SPACE(02)+SUBSTR(cNIT,2,1)+SPACE(03) +;
	                   SUBSTR(cNIT,3,1)+SPACE(02)+SUBSTR(cNIT,4,1)+SPACE(03) +;
	                   SUBSTR(cNIT,5,1)+SPACE(02)+SUBSTR(cNIT,6,1)+SPACE(03) +;
	                   SUBSTR(cNIT,7,1)+SPACE(02)+SUBSTR(cNIT,8,1)+SPACE(03) +;
	                   SUBSTR(cNIT,9,1)+SPACE(02)+SUBSTR(cNIT,10,1)+SPACE(03)+;
	                   SUBSTR(cNIT,11,1)+SPACE(02)+SUBSTR(cNIT,12,1)+SPACE(02) +;
	                   SUBSTR(cNIT,13,1)+SPACE(02)+SUBSTR(cNIT,14,1)+SPACE(03),ofont11)  //Identificacao Tributaria - NIT
	oPrint:say(435,145,cRazao,oFont11)            //Apelido/s y Nombre/s del Empleador Certificante

	oPrint:say(540,165,cTipDoc,oFont11) //Tipo DOC.
	oPrint:say(530,270,SUBSTR(cNUMDOC,1,1)+SPACE(02)+SUBSTR(cNUMDOC,2,1)+SPACE(03) +;
	                   SUBSTR(cNUMDOC,3,1)+SPACE(02)+SUBSTR(cNUMDOC,4,1)+SPACE(03) +;
	                   SUBSTR(cNUMDOC,5,1)+SPACE(02)+SUBSTR(cNUMDOC,6,1)+SPACE(03) +;
	                   SUBSTR(cNUMDOC,7,1)+SPACE(02)+SUBSTR(cNUMDOC,8,1)+SPACE(03) +;
	                   SUBSTR(cNUMDOC,9,1)+SPACE(02)+SUBSTR(cNUMDOC,10,1)+SPACE(03)+;
	                   SUBSTR(cNUMDOC,11,1)+SPACE(02)+SUBSTR(cNUMDOC,12,1)+SPACE(02) +;
	                   SUBSTR(cNUMDOC,13,1)+SPACE(02)+SUBSTR(cNUMDOC,14,1)+SPACE(03),ofont11)   //Numero Documento
	
	oPrint:say(530,910,cPriApel, oFont10)  //Ap Paterno 
	oPrint:say(530,1260,cSegApel, oFont10) //Ap Materno
	oPrint:say(530,1620,cPriNom , oFont10) //1er nombre
	oPrint:say(530,1980,cSegNom , oFont10) //2do nombre 
	
	oPrint:say(660,50,STR(YEAR(DDTINI))	+SPACE(03)+ SUBSTR(DTOC(DDTINI),4,2)	+SPACE(03)+ SUBSTR(DTOC(DDTINI),1,2),oFont11) //Data Inicial
	oPrint:say(660,500,STR(YEAR(DDTFIM))	+SPACE(03)+ SUBSTR(DTOC(DDTFIM),4,2)	+SPACE(03)+ SUBSTR(DTOC(DDTFIM),1,2),oFont11)//Data Final 
	oPrint:say(660,850,STR(YEAR(DDATABASE))	+SPACE(05)+ SUBSTR(DTOC(DDATABASE),4,2)	+SPACE(03)+ SUBSTR(DTOC(DDATABASE),1,2),oFont11) 
	oPrint:say(660,1360,cCIDADE,oFont11)      
	oPrint:say(660,2040,Substr(cCodDep,1,1)+space(04)+Substr(cCodDep,2,1),oFont11)                                   //Codigo do Estado
	oPrint:say(660,2150,Substr(cCodMun,1,1)+sPace(03)+Substr(cCodMun,2,1)+space(05)+Substr(cCodMUN,3,1),oFont11)      //Codigo Municipio
	
    //Verbas de Ingresso
    oPrint:say(0825,2050,AlinhaPict(nSalar     , "@E 999,999,999,999.99"),oFont10)       //Salarios
    oPrint:say(0875,2050,AlinhaPict(nValCesan  , "@E 999,999,999,999.99"),oFont10)       //Valor Cesantias e Intereses Cesnantias
    oPrint:say(0920,2050,AlinhaPict(nGasRepr   , "@E 999,999,999,999.99"),oFont10)       //Gastos Representacao
    oPrint:say(0975,2050,AlinhaPict(nPensaJub  , "@E 999,999,999,999.99"),oFont10)       //Pensao de Jubilacao,vejez o invalidez
    oPrint:say(1020,2050,AlinhaPict(nOutrIngr  , "@E 999,999,999,999.99"),oFont10)       //Outros Ingressos Laboral
    oPrint:say(1070,2050,AlinhaPict(nTotIngrBru, "@E 999,999,999,999.99"),oFont10n)      //Valor Total de Outros Ingressos
    // Verbas de Aportes
    oPrint:say(1190,2050,AlinhaPict(ABS(nValEPS), "@E 999,999,999,999.99"),oFont10)      //Aportes Obrigatorios por Salud
    oPrint:say(1240,2050,AlinhaPict(ABS(nValAFP), "@E 999,999,999,999.99"),oFont10)      //Aporte obrigatorios Fundo de Pensiones
    oPrint:say(1290,2050,AlinhaPict(ABS(nValAFC), "@E 999,999,999,999.99"),oFont10)     //Aporte Voluntarios
    oPrint:say(1345,2050,AlinhaPict(ABS(nValIR),  "@E 999,999,999,999.99"),oFont10n)     //Valor de la Retencion en la fuente salarios e demais pagamentos
    // Quadro - Dados a cargo do Funcionario  valores Recebidos
    // Quadro - Dados a cargo do Funcionario valores Retidos                                                               
    // Verbas outros Ingressos
    // Valor Recebido

    oPrint:say(1675,1550,AlinhaPict(nArrendRec, "@E 999,999,999,999.99"),oFont10)        //47-Arrendamentos
    oPrint:say(1725,1550,AlinhaPict(nHonorRec, "@E 999,999,999,999.99"),oFont10)         //48-Honorarios, comissoes, servicos
    oPrint:say(1780,1550,AlinhaPict(nRendFinRec, "@E 999,999,999,999.99"),oFont10)       //49-Interesses rendimentos financeiros
    oPrint:say(1840,1550,AlinhaPict(nAtFixoRec, "@E 999,999,999,999.99"),oFont10)        //50-Enajenacion de activos fijos
    oPrint:say(1890,1550,AlinhaPict(nLotRec, "@E 999,999,999,999.99"),oFont10)           //51-Loterias Rifas, apostas e similares
    oPrint:say(1940,1550,AlinhaPict(nOutrosRec, "@E 999,999,999,999.99"),oFont10)        //52-outros
    // Quadro - Dados a cargo do Funcionario valores Retidos                                                               
    // Verbas outros Ingressos
    // Valor Retido
    oPrint:say(1665,2050,AlinhaPict(nArrendRet, "@E 999,999,999,999.99"),oFont10)        //47-Arrendamentos
    oPrint:say(1715,2050,AlinhaPict(nHonorRet, "@E 999,999,999,999.99"),oFont10)         //48-Honorarios, comissoes, servicos
    oPrint:say(1770,2050,AlinhaPict(nRendFinRet, "@E 999,999,999,999.99"),oFont10)       //49-Interesses rendimentos financeiros
    oPrint:say(1830,2050,AlinhaPict(nAtFixoRet, "@E 999,999,999,999.99"),oFont10)        //50-Enajenacion de activos fijos
    oPrint:say(1880,2050,AlinhaPict(nLotRet, "@E 999,999,999,999.99"),oFont10)           //51-Loterias Rifas, apostas e similares
    oPrint:say(1930,2050,AlinhaPict(nOutrosRet, "@E 999,999,999,999.99"),oFont10)        //52-outros
    //Quadro - Dados a cargo do Funcionario Total Recebido
    oPrint:say(1980,1550,AlinhaPict(nTotVlReceb,"@E 999,999,999,999.99"),oFont10n)       //valor Recebidos 47 a 52
    oPrint:say(1980,2050,AlinhaPict(nTotVlRetido,"@E 999,999,999,999.99"),oFont10n)      //valor Total Retidos 54 a 59 
    
    oPrint:say(2030,510,TransForm(cAno,"9999"),oFont10n)                                 //Ano Competencia
    oPrint:say(2030,2050,AlinhaPict(ABS(nTotRetenAno),"@E 999,999,999,999.99"),oFont10n) //valor Total Retencoes no Ano Campos 46 + 60
    //Imprime os bens Patrimoniais do Funcionário

    //nLINHA := 2165
	   nLINHA := 2130

    For I := 1 To LEN(aBensPatr)
       
           oPrint:say(nLinha,150,aBensPatr[I,2],oFont10)                                            //Descrição do Bem
           oPrint:say(nLinha,2050,AlinhaPict(aBensPatr[I,3],"@E 999,999,999,999.99"),oFont10)       //valor do Bem Patrimonial

        nLINHA += 55
    NEXT                                      

    oPrint:say(2545,700,TransForm(cAno,"9999"),oFont10n)                                        //Ano Competencia

    nLINHA := 2700
    //nLinha += 100

    //Imprime os Dependentes
    
    For Y := 1 To LEN(aDep)                                             
        IF Y > 4
           EXIT                                                                  
        ENDIF   
        IF Y == 4
           oPrint:say(nLinha+10,150 ,aDEP[Y,1],oFont11)   //CC o NIT
           oPrint:say(nLinha+10,570,aDEP[y,2],oFont10)   //Nome do Dependente
           oPrint:say(nLinha+10,2030,aDEP[y,3],oFont10)   //Grau Parentesco
        ELSE
           oPrint:say(nLinha,150 ,aDEP[Y,1],oFont11)   //CC o NIT
           oPrint:say(nLinha,570,aDEP[y,2],oFont10)   //Nome do Dependente
           oPrint:say(nLinha,2030,aDEP[y,3],oFont10)   //Grau Parentesco
          
        ENDIF   
        nLINHA += 55
    NEXT

endif          
oPrint:EndPage()   //Finaliza a Pagina
                                                                                                           
aDep     := {}
aBensPatr:= {}
Return( Nil ) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    |fLoadLogo ºAutor  ³Abel Ribeiro        º Data ³  02/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Esta funcao carrega as imagens que serao utilizadas na      º±±
±±º          ³impressao do formulario PS6.2                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Localizado Argentina                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fLoadLogo(cNomeArq)
 
Local  cStartPath:= GetSrvProfString("Startpath","") 
 
 If Substr(cStartPath, len(cStartPath), 1) == "\"
     cImagem := cStartPath + cNomeArq        
 Else
 	 cImagem := cStartPath + "\" + cNomeArq    
 Endif
    
Return cImagem

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    |fBuscaDep ºAutor  ³Abel Ribeiro        º Data ³  02/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Esta funcao busca os dependentes do FUncionario             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Localizado Colombia                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function fBuscaDep(cMat,cCCNit,cANO)

dbSelectArea("SRB")
dbSeek(cFIL+cMAT)
While ! Eof() .And. cFIL+cMAT = SRB->RB_FILIAL+SRB->RB_MAT
	m_graupar	:= If(SRB->RB_GRAUPAR =="F",STR0010, ( If( SRB->RB_GRAUPAR =="C", STR0011, STR0012) )  ) 
	Aadd(aDep,{SRB->RB_CIC ,SRB->RB_NOME,M_GRAUPAR })
	dbSkip()
Enddo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    |fBuscaBensºAutor  ³Abel Ribeiro        º Data ³  02/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Esta funcao busca os Bens do Funcionario                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Localizado Colombia                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function fBuscaBens(cMat,cNumdoc,cANO)

dbSelectArea("RCS")
dbSetORder(4)
dbSeek(cFIl+cAno+cMAt+cNumDoc)
While ! Eof() .And. cFil+cMat = RCS->RCS_FILIAL+RCS->RCS_MAT
	Aadd(aBensPatr,{RCS->RCS_TIPORE,RCS->RCS_DESCRI,RCS->RCS_VALOR })
	dbSkip()
Enddo
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    |AlinhaPictºAutor  ³Abel Ribeiro        º Data ³  02/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Esta funcao faz o Alinhamento das Pictures dos valores      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Localizado Colombia                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AlinhaPict(nVlr,cPicture)
Local cRet
     
If Len(Alltrim(Str(Int(nVlr))))==9    
	cRet:=PADL(" ",1," ")+alltrim(Transform(nVlr,cPicture))
ElseIf Len(Alltrim(Str(Int(nVlr))))==8                    
	cRet:=PADL(" ",3," ")+alltrim(Transform(nVlr,cPicture))
ElseIf Len(Alltrim(Str(Int(nVlr))))==7                    
	cRet:=PADL(" ",5," ")+alltrim(Transform(nVlr,cPicture))
ElseIf Len(Alltrim(Str(Int(nVlr))))==6                    
	cRet:=PADL(" ",8," ")+alltrim(Transform(nVlr,cPicture))
ElseIf Len(Alltrim(Str(Int(nVlr))))==5                     
	cRet:=PADL(" ",10," ")+alltrim(Transform(nVlr,cPicture))
ElseIf Len(Alltrim(Str(Int(nVlr))))==4                       
	cRet:=PADL(" ",12," ")+alltrim(Transform(nVlr,cPicture))
ElseIf Len(Alltrim(Str(Int(nVlr))))==3                    
	cRet:=PADL(" ",15," ")+alltrim(Transform(nVlr,cPicture))
ElseIf Len(Alltrim(Str(Int(nVlr))))==2               
	cRet:=PADL(" ",17," ")+alltrim(Transform(nVlr,cPicture))
ElseIf Len(Alltrim(Str(Int(nVlr))))==1         
	cRet:=PADL(" ",19," ")+alltrim(Transform(nVlr,cPicture))
Endif
Return(cRet)



