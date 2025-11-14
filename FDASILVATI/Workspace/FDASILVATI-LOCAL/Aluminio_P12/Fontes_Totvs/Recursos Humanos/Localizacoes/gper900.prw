#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER900.CH" 
#DEFINE   nColMax	2250
#DEFINE   nLinMax  2900
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPER900  ³ Autor ³ Erika Kanamori        ³ Data ³ 10/03/10	         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite Informe de Liquidacion de Deposito Semestral CTS.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPER900()                                                	         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico - PERU                                              	     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ FNC       ³  Motivo da Alteracao 		                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Erika K.    ³29/07/10³015194/2010³Ajustes na impressao dos valores de CTS.        ³±±
±±³Leandro Dr. ³27/02/12³     TENNBS³Ajuste no tamanho do pergunte filial.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/                                                                                

Function GPER900()
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Variaveis Locais (Basicas)                            ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local cDesc1 		:= STR0001		//"Formulário de Liquidação de Depósito Semestral de CTS"
Local cDesc2 		:= STR0002		//"Será impresso de acordo com os parâmetros solicitados pelo usuário."
Local cString		:= "SRA"        // alias do arquivo principal (Base)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Variaveis Private(Basicas)                            ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private nomeprog	:= "GPER900"
Private aReturn 	:={ , 1,, 2, 2, 1,"",1 }
Private nLastKey 	:= 0
Private cPerg   	:= "GPR900"

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis Utilizadas na funcao IMPR                          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private Titulo	    := STR0001		//"Formulário de Liquidação de Depósito Semestral de CTS"
Private nTamanho    := "M"
Private cProcesso 	:= ""
Private cMes 	  	:= ""
Private cAno 	  	:= ""
Private cFilialDe 	:= ""
Private cFilialAte	:= ""
Private cMatDe		:= ""
Private cMatAte     := ""
Private oPrint

AjustaSx1()

pergunte("GPR900",.F.)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Envia controle para a funcao SETPRINT                        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
wnrel:="GPER900"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,      ,.F.,,,nTamanho) 

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis utilizadas para parametros                         ³
³ mv_par01        //  Processo 						           ³ 
³ mv_par02        //  Competencia (MMAAAA)                     ³
³ mv_par03        //  Filial De                                |
³ mv_par04        //  Filial Ate                               ³
³ mv_par05        //  Matricula De                             ³
³ mv_par06        //  Matricula Ate                            ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
nOrdem   := aReturn[8]
  
cProcesso 	:= mv_par01
cMes 	  	:= Substr(mv_par02, 1, 2)
cAno 	  	:= Substr(mv_par02, 3, 4)
cFilialDe 	:= mv_par03
cFilialAte	:= mv_par04 
cMatDe		:= mv_par05
cMatAte     := mv_par06


	//-- Objeto para impressao grafica
	oPrint 	:= TMSPrinter():New( STR0001 ) //"Formulário de Liquidação de Depósito Semestral de CTS" 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se ha impressora ativa conectada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! oPrint:IsPrinterActive() 
		oPrint:Setup()							//-- Escolhe a impressora	
		If ! oPrint:IsPrinterActive()	
			Help(" ",1,"NOPRINTGRA")			//-- Nao foi encontrada configuracao de impressora. ##Certifique-se de que as configurações da impressora estão corretas ou se há alguma impressora conectada.
			Return(Nil)
		Endif
	Endif
												
	oPrint:SetPortrait()               


Titulo := STR0001  //"Formulário de Liquidação de Depósito Semestral de CTS"


RptStatus({|lEnd| ImpGPER900(@lEnd,wnRel,cString,.F. )},Capital(Titulo))   

	oPrint:Preview()  							// Visualiza impressao grafica antes de imprimir
                                                                       
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpGPER900ºAutor  ³Erika Kanamori      º Data ³  05/03/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 
Static Function ImpGPER900(lEnd,wnRel,cString,lGeraLanc ) 
         
Local cFilAnt:= "" 
Local cVerbasCTS:= ""                               
Local cVerbas:= "" 
Local nSavRec
Local nSavOrdem 
Local nAux
Local nDiasRem:= 0 
Local nDiasAcum:= 0
Local dData                       
Local aPerFechado:= {}
Local aVerbasCTS := {}

//Vaviaveis private para impressao 
Private aInfo:= {}
Private cCargoRep:= ""
Private cNomeRep := ""	
Private cDataPago:= ""
Private cEntCTS  := ""
Private nVerbaSal:= 0   
Private nAsignFam:= 0
Private nAlimPrin:= 0  
Private nBonifica:= 0
Private nComissao:= 0  
Private nHoraExtr:= 0 
Private nGratific:= 0
Private nOutros  := 0  
Private nBaseCTS := 0
Private nValCTS  := 0
Private nMontoCTS:= 0
Private nAnos	 := 0
Private nMeses	 := 0
Private nDias	 := 0
Private nMontoMes:= 0
Private nMontoDia:= 0
Private dDataIni
Private dDataFim

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objetos para Impressao Grafica - Declaracao das Fontes Utilizadas.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oFont09, oFont10, oFont10n, oFont12n 


oFont09	:= TFont():New("Courier New",09,09,,.F.,,,,.T.,.F.) 
oFont10 := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
oFont10n:= TFont():New("Courier New",10,10,,.T.,,,,.T.,.F.)     //Negrito//
oFont12n:= TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.)     //Negrito//

nEpoca:= SET(5,1910)
//-- MUDAR ANO PARA 4 DIGITOS 
SET CENTURY ON                                                                     

dbSelectArea("SRA")
nSavRec   := RecNo()
nSavOrdem := IndexOrd()	
dbSetOrder(RetOrder("SRA","RA_FILIAL+RA_MAT"))
dbSeek(cFilialDe+cMatDe,.T.) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Regua de Processamento                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetPrc(0,0)      
	 
SetRegua(("SRA")->(RecCount()))       

While SRA->(!Eof()) .And. SRA->RA_FILIAL + SRA->RA_MAT <= cFilialAte + cMatAte
	
	If SRA->RA_TIPOSAL == "1" 
		If SRA->RA_FILIAL <> cFilAnt
		  fInfo(@aInfo, ("SRA")->RA_FILIAL)
		  
		  //carrega periodos do mes selecionado
		  fRetPerComp( cMes, cAno, , cProcesso, , , @aPerFechado )
		  If !( len(aPerFechado) < 1 )
		  	aSort(aPerFechado,,,{|x,y| x[2] < y[2] }) 
		  	cDataPago:= DtoC(aPerFechado[1,9])
		  Endif
		  
		  //carrega parametros da empresa
		  cNomeRep := fTabela("S015", 01, 12)
		  cCargoRep:= fTabela("S015", 01, 13)
		  
		  //carrega verbas salariais
		  cVerbas:= fGetCodFol("0031")+ "/"
		  cVerbas+= fGetCodFol("0032")+ "/"
		  cVerbas+= fGetCodFol("0033")+ "/"
		  cVerbas+= fGetCodFol("0217")+ "/"
		  cVerbas+= fGetCodFol("0218")+ "/"
		  cVerbas+= fGetCodFol("0219")+ "/"
		  cVerbas+= fGetCodFol("0220")+ "/"
		  cVerbas+= fGetCodFol("1054")+ "/"
		  cVerbas+= fGetCodFol("0034")
		  	
		  cVerbasCTS:= fGetCodFol("1132") + "/"
		  cVerbasCTS+= fGetCodFol("1101") + "/"
		  cVerbasCTS+= fGetCodFol("1129") + "/"		  
		  cVerbasCTS+= fGetCodFol("0671")
		  	  
		  cFilAnt := SRA->RA_FILIAL
		Endif                       
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Movimenta Regua de Processamento                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 	IncRegua()    
	 	
	 	//Zera variaveis private para cada funcionario
	 	nVerbaSal:= nAsignFam:= nAlimPrin:= nBonifica:= 0   
		nComissao:= nHoraExtr:= nGratific:= nOutros  := 0    
		nBaseCTS := nValCTS  := nMontoCTS:= nAnos	  := 0
		nMeses	 := nDias	 := nMontoMes:= nMontoDia := 0
		dDataIni := dDataFim := CtoD("//")
		
		nPos:= fPosTab("S024", SRA->RA_CODCTS, "==", 04)
	  	If nPos > 0
	  		cEntCTS:= fTabela("S024", nPos, 05)  
	  	Endif

		//carrega periodos do mes selecionado se o atual eh diferente do solicitado
		If Len(aPerFechado) > 1 .And. aPerFechado[1][3]+aPerFechado[1][4]+aPerFechado[1][7] # cMes+cAno+cProcesso
			fRetPerComp( cMes, cAno, , cProcesso, , , @aPerFechado )
		EndIf
		
		If !( len(aPerFechado) < 1 ) 
		                    
			aVerbasCTS:= fBuscaAcmPer( , , , , , aPerFechado[1,1], aPerFechado[len(aPerFechado),1], , , , .T. )
			
			If !(len(aVerbasCTS) < 1)
				For nAux:= 1 to len(aVerbasCTS) Step 1
					If aVerbasCTS[nAux,1] $ cVerbasCTS
						Do Case
							Case aVerbasCTS[nAux,1] == fGetCodFol("1132")	//Base CTS
								nBaseCTS:= aVerbasCTS[nAux,3]
							Case aVerbasCTS[nAux,1] == fGetCodFol("1101")  //Neto Segunda Moeda
								nMontoCTS+= aVerbasCTS[nAux,3]
							Case aVerbasCTS[nAux,1] == fGetCodFol("1129")  //Acumulado Semestre Anterior 
								nValCTS  += aVerbasCTS[nAux,3]
								nDiasAcum+= aVerbasCTS[nAux,2]
								dDataIni:= SRA->RA_ADMISSA
							Case aVerbasCTS[nAux,1] == fGetCodFol("0671")	//CTS
								nValCTS  += aVerbasCTS[nAux,3]
								nDiasAcum+= aVerbasCTS[nAux,2]
						EndCase
					Endif
				End
			Endif    
			
			If nValCTS > 0     
				If nDiasAcum > 0
					nAnos := Int(nDiasAcum / 360)
					nDiasAcum-= ( nAnos * 360 )
					nMeses:= Int(nDiasAcum / 30)   
					nDiasAcum-= ( nMeses * 30 )
					nDias := nDiasAcum
				Endif
				If nMontoCTS == 0
					nMontoCTS:= nValCTS
				Endif
				
				nMontoMes:= nBaseCTS / 12 * ((( nAnos * 12 ) + nMeses ))
				nMontoDia:= nValCTS - nMontoMes
			
			    dData := CtoD("01/"+cMes+"/"+cAno)
			                                                                                             
			    aPerFechado:= {}
			    //busca verbas do mes anterior           
			    fRetPerComp( StrZero(Month(MonthSub(dData,1)), 2), StrZero(Year(MonthSub(dData,1)),4), , cProcesso, , , @aPerFechado )
			    aVerbasFunc:= fBuscaAcmPer( , , , , , aPerFechado[1,1], aPerFechado[len(aPerFechado),1], aPerFechado[1,2], aPerFechado[len(aPerFechado),2], , .T. )
			    
			    If !(len(aVerbasFunc) < 1)
					For nAux:= 1 to len(aVerbasFunc) Step 1
						If aVerbasFunc[nAux,1] $ cVerbas .And. PosSRV(aVerbasFunc[nAux,1] , SRA->RA_FILIAL , "SRV->RV_FGTS" ) == "S"
							If aVerbasFunc[nAux,1] == fGetCodFol("0034") //salario familia
								nAsignFam += aVerbasFunc[nAux,3]
							Else	
								nVerbaSal += aVerbasFunc[nAux,3] 
							Endif
						Endif
					End  
				Endif
			                                                                          
			 
			 	//busca verbas do semestre correspondente                             		
				nDiasRem:= 180
				If Empty(dDataIni)
					dDataIni:= MonthSub(dData,6)
				Endif      
				
				dDataFim:= MonthSub(dData, 1)
				dDataFim:= CtoD( StrZero(f_UltDia(dDataFim), 2) + SubStr(DtoC(dDataFim), 3, 8))
				
				If !Empty(SRA->RA_DEMISSA) .And. Month(SRA->RA_DEMISSA) == Month(dData)
					dDataFim:= SRA->RA_DEMISSA
				Endif
				
		        If !(SRA->RA_ADMISSA < MonthSub(dData, 6))
		        	dDataIni:= SRA->RA_ADMISSA
		            nDiasRem:= DateDiffDay( SRA->RA_ADMISSA, dData )
		            nDiasRem:= Min(nDiasRem, 180 )
		        EndIf    
		        
				nAlimPrin:= fBaseCTS(dData, "SRV->RV_FGTS == 'S' .AND. SRV->RV_TPREMU == '1'", nDiasRem)
				nBonifica:= fBaseCTS(dData, "SRV->RV_FGTS == 'S' .AND. SRV->RV_TPREMU == '2'", nDiasRem)
				nComissao:= fBaseCTS(dData, "SRV->RV_FGTS == 'S' .AND. SRV->RV_TPREMU == '3'", nDiasRem)
				nHoraExtr:= fBaseCTS(dData, "SRV->RV_FGTS == 'S' .AND. SRV->RV_HE == 'S'"    , nDiasRem)
				nGratific:= fBaseCTS(dData, "SRV->RV_FGTS == 'S' .AND. SRV->RV_TPREMU == '4'", nDiasRem)
				
                nOutros	 := nBaseCTS - ( nAsignFam + nVerbaSal + nAlimPrin + nBonifica + nComissao + nHoraExtr + nGratific )
				
				Gera900()     
				
			Endif
			
		Endif
	Endif
	("SRA")->(dbSkip())   

End	

dbSelectArea("SRA")
dbSetOrder(nSavOrdem)
dbGoTo(nSavRec)		
	 
	
//--Retornar Set Epoch Padrao
SET(5,nEpoca)

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gera900   ºAutor  ³Erika Kanamori      º Data ³  05/03/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Gera900()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³LIQUIDACION DE DEPOSITO SEMESTRAL DE CTS.                                   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
oPrint:StartPage() 			//Inicia uma nova pagina   

oPrint:Box ( 0020, 0035, 2500, nColMax )
oPrint:Box ( 0027, 0045, 2488, nColMax-7 )

oPrint:Box ( 0065, 0400, 0150, 2000 )
oPrint:say ( 0080, 0800, STR0003, oFont12n )   //"LIQUIDACIÓN DE DEPÓSITO SEMESTRAL DE CTS" 

oPrint:say ( 0300, 0250, aInfo[3], oFont09 ) 
oPrint:say ( 0300, 0250, Replicate("_", 35), oFont10) 
oPrint:say ( 0300, 0900, STR0004, oFont10)		//", RUC Nº"  
oPrint:say ( 0300, 1050, aInfo[8], oFont09 )   
oPrint:say ( 0300, 1050, Replicate("_", 15), oFont10)
oPrint:say ( 0300, 1450, STR0005 , oFont10)		//", domiciliada en"



oPrint:say ( 0350, 0150, aInfo[4], oFont09 )
oPrint:say ( 0350, 0150, Replicate("_", 55), oFont10)
oPrint:say ( 0350, 1170, STR0006 , oFont10)		//", representada por su"  
oPrint:say ( 0350, 1560, cCargoRep, oFont09) 
oPrint:say ( 0350, 1560, Replicate("_", 27), oFont10)

oPrint:say ( 0400, 0150, cNomeRep, oFont09)
oPrint:say ( 0400, 0150, Replicate("_", 27), oFont10)
oPrint:say ( 0400, 0650, STR0007, oFont10)      //", en aplicación del artículo 24º del TUO del D. Leg. Nº 650, Ley de Compensación"

oPrint:say ( 0450, 0150, STR0008, oFont10)		//"por Tiempo de Servicios aprobado mediante el D.S. Nº 001-97-TR, otorga a" 
oPrint:say ( 0450, 1460, SRA->RA_PRINOME, oFont09)
oPrint:say ( 0450, 1460, Replicate("_", 37), oFont10)

oPrint:say ( 0500, 0150, SRA->RA_PRISOBR, oFont09)
oPrint:say ( 0500, 0850, SRA->RA_SECSOBR, oFont09)
oPrint:say ( 0500, 0150, Replicate("_", 75), oFont10)
oPrint:say ( 0500, 1500, STR0009, oFont10)		//", la presente constancia del"

oPrint:say ( 0550, 0150, STR0010, oFont10)		//"depósito de su Compensación por Tiempo de Servicios realizado el"
oPrint:say ( 0550, 1310, cDataPago, oFont09)	
oPrint:say ( 0550, 1500, STR0011, oFont10)			//", en la cuenta CTS Nº"
oPrint:say ( 0550, 1880, SRA->RA_CTDPFGT, oFont09)
oPrint:say ( 0550, 1880, Replicate("_", 12) + ",", oFont10) 

oPrint:say ( 0600, 0150, STR0012, oFont10)			//"del (1)"      
oPrint:say ( 0600, 0350, cEntCTS, oFont09) 
oPrint:say ( 0600, 0350, Replicate("_", 28), oFont10) 
oPrint:say ( 0600, 0900, STR0013, oFont10)			//", por los seguientes montos y períodos:"


oPrint:say ( 0700, 0150, STR0014, oFont10n)			//"1. Período(s) que se liquida(n):" 
oPrint:say ( 0750, 0200, STR0015, oFont10)			//"Del"
oPrint:say ( 0750, 0270, DtoC(dDataIni), oFont09)	
oPrint:say ( 0750, 0500, STR0016, oFont10)			//"al"
oPrint:say ( 0750, 0550, DtoC(dDataFim), oFont09)	

oPrint:say ( 0750, 0800, Transform(nAnos, "99"), oFont09) 
oPrint:say ( 0750, 0850, STR0017, oFont10)			//"años,"
oPrint:say ( 0750, 0950, Transform(nMeses, "99"), oFont09) 
oPrint:say ( 0750, 1000, STR0018, oFont10)			//"meses,"
oPrint:say ( 0750, 1120, Transform(nDias, "99"), oFont09) 
oPrint:say ( 0750, 1170, STR0019, oFont10)			//"días."


oPrint:say ( 0850, 0150, STR0020, oFont10n)			//"2. Remuneración computable:"
oPrint:say ( 0900, 0200, STR0021, oFont10)			//"- Básico"     
oPrint:say ( 0900, 1500, STR0030, oFont10)			//"S/." 
oPrint:say ( 0900, 1650, Transform(nVerbaSal, "999,999,999.99"), oFont09)
oPrint:say ( 0900, 1550, Replicate("_", 20), oFont10)			
oPrint:say ( 0950, 0200, STR0022, oFont10)			//"- Asignación familiar"
oPrint:say ( 0950, 1500, STR0030, oFont10)			//"S/."    
oPrint:say ( 0950, 1650, Transform(nAsignFam, "999,999,999.99"), oFont09)       
oPrint:say ( 0950, 1550, Replicate("_", 20), oFont10)	
oPrint:say ( 1000, 0200, STR0023, oFont10)			//"- Alimentación principal"
oPrint:say ( 1000, 1500, STR0030, oFont10)			//"S/."    
oPrint:say ( 1000, 1650, Transform(nAlimPrin, "999,999,999.99"), oFont09)
oPrint:say ( 1000, 1550, Replicate("_", 20), oFont10)	
oPrint:say ( 1050, 0200, STR0024, oFont10)			//"- Bonificaciones"
oPrint:say ( 1050, 1500, STR0030, oFont10)			//"S/." 
oPrint:say ( 1050, 1650, Transform(nBonifica, "999,999,999.99"), oFont09)
oPrint:say ( 1050, 1550, Replicate("_", 20), oFont10)	
oPrint:say ( 1100, 0200, STR0025, oFont10)			//"- Comisiones (promedio semestral)"
oPrint:say ( 1100, 1500, STR0030, oFont10)			//"S/." 
oPrint:say ( 1100, 1650, Transform(nComissao, "999,999,999.99"), oFont09)
oPrint:say ( 1100, 1550, Replicate("_", 20), oFont10)	
oPrint:say ( 1150, 0200, STR0026, oFont10)			//"- Horas extras (promedio semestral)"
oPrint:say ( 1150, 1500, STR0030, oFont10)			//"S/."   
oPrint:say ( 1150, 1650, Transform(nHoraExtr, "999,999,999.99"), oFont09)
oPrint:say ( 1150, 1550, Replicate("_", 20), oFont10)	
oPrint:say ( 1200, 0200, STR0027, oFont10)			//"- Gratificaciones (dozavos, sextos o promedio)"
oPrint:say ( 1200, 1500, STR0030, oFont10)			//"S/."               
oPrint:say ( 1200, 1650, Transform(nGratific, "999,999,999.99"), oFont09)
oPrint:say ( 1200, 1550, Replicate("_", 20), oFont10)	
oPrint:say ( 1250, 0200, STR0028, oFont10)			//"- Otros conceptos percibidos regularmente (especificar)"
oPrint:say ( 1250, 1500, STR0030, oFont10)			//"S/."               
oPrint:say ( 1250, 1650, Transform(nOutros, "999,999,999.99"), oFont09)
oPrint:say ( 1250, 1550, Replicate("_", 20), oFont10)	

oPrint:line( 1300, 1450, 1300, 2000 ) 
oPrint:line( 1301, 1450, 1301, 2000 )
oPrint:say ( 1350, 0200, STR0029, oFont10n)			//"TOTAL"
oPrint:say ( 1350, 1500, STR0030, oFont10)			//"S/."         
oPrint:say ( 1350, 1650, Transform(nBaseCTS, "999,999,999.99"), oFont09)
oPrint:say ( 1350, 1550, Replicate("_", 20), oFont10) 


oPrint:say ( 1450, 0150, STR0031, oFont10n)			//"CÁLCULO: 
oPrint:say ( 1500, 0200, STR0032, oFont10)			//"- Por los meses completos:"

oPrint:say ( 1550, 0250, STR0030, oFont10)			//"S/."
oPrint:say ( 1550, 0300, Transform(nBaseCTS, "999,999,999.99"), oFont09)
oPrint:say ( 1550, 0600, "/ 12 x ", oFont10)	
oPrint:say ( 1550, 0900, Transform(((nAnos*12) + nMeses), "99") + "  =", oFont09) 
oPrint:say ( 1550, 1500, STR0030, oFont10)			//"S/."
oPrint:say ( 1550, 1550, Replicate("_", 20), oFont10)                   
oPrint:say ( 1550, 1650, Transform(nMontoMes, "999,999,999.99"), oFont09)

oPrint:say ( 1600, 0200, STR0033, oFont10)			//"- Por los días:"
                                                           
oPrint:say ( 1650, 0250, STR0030, oFont10)			//"S/."              
oPrint:say ( 1650, 0300, Transform(nBaseCTS, "999,999,999.99"), oFont09)
oPrint:say ( 1650, 0600, "/ 12 x 30 x", oFont10)	
oPrint:say ( 1650, 0900, Transform(nDias, "99") + "  =", oFont09) 
oPrint:say ( 1650, 1500, STR0030, oFont10)			//"S/."     
oPrint:say ( 1650, 1550, Replicate("_", 20), oFont10)                   
oPrint:say ( 1650, 1650, Transform(nMontoDia, "999,999,999.99"), oFont09)

oPrint:line( 1700, 1450, 1700, 2000 ) 
oPrint:line( 1701, 1450, 1701, 2000 )
                        

oPrint:say ( 1750, 0150, STR0029, oFont10n )			//"TOTAL"
oPrint:say ( 1750, 1500, STR0030, oFont10)				//"S/." 
oPrint:say ( 1750, 1650, Transform(nValCTS, "999,999,999.99"), oFont09)
oPrint:say ( 1750, 1550, Replicate("_", 20), oFont10)                                                     

oPrint:say ( 1850, 0150, STR0034 + Replicate("_", 20), oFont10n )			//"MONTO DEPOSITADO (1): S/."
oPrint:say ( 1850, 0650, Transform(nMontoCTS, "999,999,999.99"), oFont09)
               
                                                      
oPrint:say ( 1950, 0150, Replicate("_", 40), oFont10)
oPrint:say ( 1950, 1200, Replicate("_", 50), oFont10)
                                              
oPrint:say ( 2000, 0150, STR0035, oFont10)		//"Firma del Trabajador"
oPrint:say ( 2000, 1200, STR0036, oFont10)		//"Firma del representante del empleador"
                                                  
oPrint:say ( 2150, 0150, STR0037, oFont10)		//"(1) Tipo de cambio utilizado:"
oPrint:say ( 2150, 0700, Replicate("_", 50) , oFont10)
 
oPrint:Endpage()                                                          


Return             





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER900   ºAutor  ³Erika Kanamori      º Data ³  03/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula a base CTS, considerando o campo RV_TPREMU.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fBaseCTS(dData, cCondicao, nDiasRem)
    
Local nMes:= Month(MonthSub(dData, 6))
Local cAno:= StrZero(Year(MonthSub(dData, 6)), 4)
Local cVerba:= ""
Local nSemestre:= 1  
Local nAux:= 1
Local nValAcum:= 0  
Local nOcorre:= 0
Local nRemComput:= 0
Local nRemImprec:= 0
Local nRemVariab:= 0
Local nRemSemest:= 0
Local nRemAnual:= 0
Local nTotal:= 0                                                             
Local aPerFechado:= {}  
Local aVerbasSem := {} 
Local aVerbasFunc:= {}
    

For nSemestre:= 1 to 6 Step 1    
	fRetPerComp( StrZero(nMes, 2), cAno, NIL , SRA->RA_PROCES, NIL, , @aPerFechado )
   
    If ( !(len(aPerFechado) < 1 ) )
    	aSort(aPerFechado,,,{|x,y| x[2] < y[2] })
    	If ( SRA->RA_TIPOPGT == "M" )
    		aVerbasFunc:= fBuscaAcmPer( , cCondicao, "V", , , aPerFechado[len(aPerFechado), 1], aPerFechado[len(aPerFechado), 1], "  ", "  ", Nil, .T. )
    	Else
 			aVerbasFunc:= fBuscaAcmPer( , cCondicao, "V", , , aPerFechado[1,1], aPerFechado[len(aPerFechado), 1], aPerFechado[1, 2], aPerFechado[len(aPerFechado), 2], Nil, .T. )
    	EndIF
    	If !( len(aVerbasFunc) < 1 )
    		For nAux:= 1 to len(aVerbasFunc) Step 1
    			If PosSRV( aVerbasFunc[nAux, 1], SRA->RA_FILIAL, "RV_REMCOMP" ) <> " "
    				Aadd( aVerbasSem, aVerbasFunc[nAux] )
    			Else
    				If nSemestre == 6
    					nRemComput+= aVerbasFunc[nAux, 3]
					Endif
				Endif
			End
   		Endif
   	Endif	  	
   	nMes++               
   	If nMes > 12
   		nMes:= 1
   		cAno:= Transform(Val(cAno)+ 1, "9999")
   	EndIF
End
    
If !(len(aVerbasSem) < 1)
    aSort(aVerbasSem,,,{|x,y| x[1] < y[1] })
	aAdd(aVerbasSem, { , , })
    cVerba:= aVerbasSem[1,1]
 	nValAcum:= aVerbasSem[1,3]
    nOcorre:= 1
    For nAux:= 1 to len(aVerbasSem) Step 1
    	If !Empty(cVerba)
	    	If cVerba == aVerbasSem[nAux, 1]
	     		nOcorre++
	      		nValAcum+= aVerbasSem[nAux, 3]
			Else
				Do Case
					Case PosSRV( cVerba, SRA->RA_FILIAL, "RV_REMCOMP" ) == "1"
						nRemImprec+= (nValAcum/nDiasRem ) * 30
	    			Case PosSRV( cVerba, SRA->RA_FILIAL, "RV_REMCOMP" ) == "2"
	    				If nOcorre >= 3
	    					nRemVariab+= nValAcum/nOcorre
	  					Endif
	  				Case PosSRV( cVerba, SRA->RA_FILIAL, "RV_REMCOMP" ) == "3"
	    				nRemSemest+= nValAcum/6
	   				Case PosSRV( cVerba, SRA->RA_FILIAL, "RV_REMCOMP" ) == "4"
	    				nRemAnual += nValAcum/12          
	   			EndCase
	    		cVerba:= aVerbasSem[nAux, 1]
	   			nValAcum:= aVerbasSem[nAux, 3]
	    		nOcorre:= 1
    		Endif
    	Endif
    End 
Endif  

nTotal:= nRemComput + nRemImprec + nRemVariab + nRemSemest + nRemAnual     

Return(nTotal)                                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSx1 ºAutor  ³Leandro Drumond     º Data ³  27/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ 															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()
Local aArea	  := GetArea()

If SX1->(dbSeek(PadR( "GPR900", 10 )+"03"))

  	If !((SX1->X1_TAMANHO) == FWGETTAMFILIAL )
		RecLock("SX1",.F.)
		SX1->X1_TAMANHO := FWGETTAMFILIAL
		MsUnlock()
		
		If SX1->(dbSeek(PadR( "GPR900", 10 )+"04"))
			RecLock("SX1",.F.)
			SX1->X1_TAMANHO := FWGETTAMFILIAL
			MsUnlock()
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return Nil