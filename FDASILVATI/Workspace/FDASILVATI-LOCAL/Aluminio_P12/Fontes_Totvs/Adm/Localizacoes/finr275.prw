#INCLUDE "FINR275.ch"
#Include "PROTHEUS.CH"

Static lFWCodFil := FindFunction("FWCodFil")

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FINR275  ³ Autor ³ Paulo Augusto         ³ Data ³ 12.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Resumo de Cliente                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  DATA    ³ BOPS ³                  ALTERACAO                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINR275()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros:                                        	³
//³ mv_par01             // Data Inicial ?             	³
//³ mv_par02             // Data Final ?               	³
//³ mv_par03             // De Filial     ?           	³
//³ mv_par04             // Ate Filial  ?              	³
//³ mv_par05             // Quebra por Filial?        	³
//³ mv_par06             // Qual Moedas     			³
//³ mv_par07             // Outras Moedas?   			³
//³ mv_par08             // Imprime por?             	³
//³ mv_par09             // Valor minimo de impressao?" ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cCabec1   := Space( 0 )
Local cCabec2   := Space( 0 )
Local cDesc1    := Space( 0 )
Local cDesc2    := Space( 0 )
Local cDesc3    := Space( 0 )
Local nLimite   := 220              
Local aOrdem    := {}            
Local lEnd       := .T.
Local cPerg     := PADR( "FIR275", 6 )
Local cNRel

Private cNomeProg := "FINR275"        // nome do programa
Private cTitulo   := ""
Private cTamanho  := "G"               
Private aReturn := {OemToAnsi(STR0001),1,OemToAnsi(STR0002),1, 1,1,"",1}    //"Zebrado"###"Administracao"
Private m_pag      := 1
Private nLastKey   := 0  // Controla o cancelamento da SetPrint e SetDefault

cNRel  := cNomeProg


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas, busca o padrao da Nfiscal           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF nLastKey == 27
  Return
ENDIF

Pergunte("FIR275",.F.)
                        
cTitulo   := STR0003 //"Resumo de clientes que pagaram em dinheiro"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia control para funcion SETPRINT                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNRel := SetPrint( "SE1", cNRel, cPerg, cTitulo, cDesc1, ;
                    cDesc2, cDesc3, .F., aOrdem, .T., ;
                    cTamanho, .T., .f. )

IF nLastKey == 27
   RETURN nil
ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Posicion del Formulario en la Impresora             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault( aReturn, "SE1" )

IF nLastKey == 27
   SET PRINTER TO
   SET PRINT OFF
   RETURN
ENDIF

Private lProc  := .f.

RptStatus( { ||Fir275Imp() } )

SET PRINTER TO

IF aReturn[5] == 1
   SET PRINTER TO
   DbCommitAll()
   OurSpool(cNRel)
ENDIF

Ms_Flush()

RETURN nil

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Determina los límites de impresión                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Fir275Imp ³ Autor ³   Paulo Augusto       ³ Data ³ 12/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Impressao                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION Fir275Imp()

Local nLine    := 60
Local nCredCli := 0
Local nValorRec:= 0
Local nNumTit	:= 0
Local nMumTitF	:=0
Local nTotMO   := 0
Local nRecno   := 0
Local aFields  := Array( 0 )
Local cDbfTmp
Local cNtxTmp
Local nPosTp
Local nSigno := Iif (MV_PAR08==3, -1,1)  
Local cFil	:= ""   
Local nTotFil	:= 0  
Local cCredInm	:=	If(SES->(FieldPos("ES_RCOPGER")) > 0, GetSESTipos({|| ES_RCOPGER == "2"},"1"), "" )
lOCAL cFilAnt := ""
Local aEmp	:={}
Local lGestao	:= Iif( lFWCodFil, FWSizeFilial() > 2, .F. )	// Indica se usa Gestao Corporativa

Private nDecs := MsDecimais(mv_par06)

cCredInm	:=	IIf(Empty(cCredInm),"TF /EF ",cCredInm)

AAdd( aFields, { "FILSIS"	,"C", IIf( lFWCodFil, FWGETTAMFILIAL, 2 ), 0 } )
AAdd( aFields, { "CODCLI"	,"C", TamSX3('A1_COD')[1], 0 } )
AAdd( aFields, { "LOJCLI"	,"C", TamSX3('A1_LOJA')[1], 0 } )
AAdd( aFields, { "NOME"	,"C", TamSX3('A1_NOME')[1], 0 } )
AAdd( aFields, { "CGC"		,"C", TamSX3('A1_CGC')[1], 0 } )
AAdd( aFields, { "ENDERECO"	,"C", TamSX3('A1_END')[1], 0 } )
AAdd( aFields, { "MUNICIPIO","C", TamSX3('A1_MUN')[1], 0 } )    						
AAdd( aFields, { "ESTADO"	,"C", TamSX3('A1_EST')[1], 0 } )
AAdd( aFields, { "NUMPAGTOS","N", 5, 0 } )
AAdd( aFields, { "VALOR"	,"N", TamSX3('E1_VLCRUZ')[1], TamSX3('E1_VLCRUZ')[2] } )


cDbfTmp := CriaTrab( aFields, .t. ) + GetDBExtension()
cNtxTmp := CriaTrab( , .f. ) + OrdBagExt()

DbSelectArea("SA1")
DbSetOrder(1)

IF !Empty( Select( "TRB" ) )
   DbSelectArea( "TRB" )
   DbCloseArea()
ENDIF

FErase( cNtxTmp )

DbUseArea( .T., __cRDDNTTS, cDbfTmp, "TRB", .f., .f. )

DbCreateIndex( cNtxTmp, "FILSIS+CODCLI+LOJCLI", { || FILSIS+CODCLI+LOJCLI }, .f. )

DbSelectArea( "SE5" )
DbSetOrder( 6 )   	// por data  
If !Empty(xFilial("SE5") )
	SE5->(DbSeek(mv_par03+Dtos(mv_par01),.T.))
Else
	SE5->(DbSeek(xFilial("SE5")+Dtos(mv_par01),.T.))
Endif
aEmp:=SM0->(GetArea())
cFilAnt := SE5->E5_FILIAL
aEmp:=SM0->(GetArea())
SetRegua(RecCount())
While !SE5->(EoF()) .AND. SE5->E5_FILIAL >= mv_par03 .And.SE5->E5_FILIAL <= mv_par04  
   	
   	If !Empty(xFilial( "SE5" ) ) .And. cFilAnt <> SE5->E5_FILIAL
		SM0->(DbSkip())	   
   	EndIf
   	
   	IF SE5->E5_DTDIGIT >= mv_par01 .And. SE5->E5_DTDIGIT <= mv_par02 
		If mv_par05 == 1//Por Filial
		   	cChave:=" SE5->E5_FILIAL + SE5->E5_CLIfor + SE5->E5_LOJA "
   		Else
   			cChave:='"  " + SE5->E5_CLIfor + SE5->E5_LOJA '
   		EndIf
		DbSelectArea( "TRB" )
   		If !DbSeek(&cChave)
		    If Empty( Iif( lGestao, FWFilial("SA1"), xFilial( "SA1" ) ) )
		   		SA1->(DbSeek( xFilial( "SA1" ) + SE5->E5_CLIFOR + SE5->E5_LOJA ))
		   	Else
		   		SA1->(DbSeek( IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL ) + SE5->E5_CLIFOR + SE5->E5_LOJA ))
			EndIf	
		   	TRB->( DbAppend() ) 
			If mv_par05 == 1
				TRB->FILSIS		:= SE5->E5_FILIAL
			Else
   				TRB->FILSIS		:= "  "	
			End		
			TRB->CODCLI    	:= SA1->A1_COD 
   			TRB->LOJCLI		:=SA1->A1_LOJA
   			TRB->NOME   := SA1->A1_NOME
			
			TRB->CGC       := SA1->A1_CGC
			TRB->ENDERECO  := SA1->A1_END
			TRB->MUNICIPIO := SA1->A1_MUN     						
			TRB->ESTADO 	:= SA1->A1_EST    
		Else
            RecLock("TRB",.F.)
		EndIF
		If (mv_par07== 2 .AND. mv_par06 == Val(SE5->E5_MOEDA) ) .Or. mv_par07 == 1	
	    	If SE5->E5_TIPODOC $ "VL" .And. SE5->E5_RECPAG == "R" .And. Empty(SE5->E5_ORDREC)  .or.;
	    	   SE5->E5_TIPO $ cCredInm  .And. SE5->E5_RECPAG == "R" .And. !Empty(SE5->E5_ORDREC)
   		   	 
   		   	   	TRB->VALOR	:=  TRB->VALOR +( Round(xMoeda(SE5->E5_VALOR,Val(SE5->E5_MOEDA),mv_par06,SE5->E5_DATA,nDecs+1),nDecs)* nSigno)
			   	TRB->NUMPAGTOS:= TRB->NUMPAGTOS +1
	      	EndIf
      	EndIf
      	MsUnlock()
    EndIf
    cFilAnt := SE5->E5_FILIAL
    SE5->(DbSkip())
	IncRegua()
EndDo                

SM0->(RestArea(aEmp))
DbSelectArea( "TRB" )
DbClearIndex()
FErase( cNtxTmp )

IF mv_par08 == 1
	DbCreateIndex( cNtxTmp, "FILSIS+NOME", ;
    { ||FILSIS+ NOME }, .f. )
ELSEIf mv_par08 == 2
      DbCreateIndex( cNtxTmp, "FILSIS+CODCLI+LOJCLI", ;
                     { || FILSIS+CODCLI+LOJCLI }, .f. )
ELSE
     DbCreateIndex( cNtxTmp, "VALOR", ;
                     { || FILSIS+VALOR }, .f. )
ENDIF

SetRegua( RecCount() )
DbGoTop()

nLine := 60

cFil:= FILSIS	
WHILE !EoF()        

	If Abs(VALOR) >= mv_par09 
		nValorRec := nValorRec + VALOR
		nTotFil	:= nTotFil + VALOR
	    nNumTit	:= nNumTit + NUMPAGTOS
		nMumTitF:= nMumTitF + NUMPAGTOS 
		If nLine >= 60
			Fir275Cab(@lProc,@nLine)
		EndIf
		Fir275It(@nLine)
	EndIF	
	
	cFil:= FILSIS	
	DbSkip()
	
	If cFil <> FILSIS	.AND. Abs(nTotFil) >= mv_par09 
		If nLine >= 60
			Fir275Cab(@lProc,@nLine)
		EndIf
		Fir275Tot(@nLine,cFil,nTotFil,nMumTitF)
		nTotFil	:= 0
		nMumTitF:= 0
	EndIf    

	IncRegua()
EndDo

If nLine >= 60
	Fir275Cab(@lProc,@nLine)
EndIf
Fir275TotG(@nLine,@nNumTit,@nValorRec)

TRB->( DbCloseArea() )
FErase( cDbfTmp )
FErase( cNtxTmp )

RETURN NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Fir275Cab ³ Autor ³   Paulo Augusto       ³ Data ³ 12/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do cabecalho                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static FUNCTION Fir275Cab(lProc,nLine)
Local cCabec1,cCabec2
cTitulo   := STR0004 + GETMV("MV_SIMB"+ Alltrim(Str(MV_PAR06)))+" " +Alltrim(Str(MV_PAR09)) + STR0005 +  dtoc(mv_par01) + STR0006  +  dtoc(mv_par02) //"Resumo de clientes que pagaram mais de "###" em dinheiro no periodo de: "###" ate "

   IF !lProc
      lProc := .t.
   ENDIF

//   IF nLine >= 60
         cCabec1 :=  STR0007 //"Codigo    Razao Social                                           RFC               Endereco                                             Municipio                  Estado         No. Pagtos        Total Pago"
         cCabec2 := ""
//                    1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//                             1         2         3         4         5         6         7         8         9         10        11        12        13        14        15             16                  17

      Cabec( cTitulo, cCabec1, Ccabec2, cNomeProg, cTamanho, 18 )

      nLine := 09 

 //  ENDIF

RETURN NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Fir275It  ³ Autor ³   Paulo Augusto       ³ Data ³ 12/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao dos Itens                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION Fir275It(nLine)

@ nLine,  00 PSAY CODCLI
@ nLine,  11 PSAY NOME
@ nLine,  66 PSAY CGC Picture PesqPict('SA1','A1_CGC')
@ nLine,  85 PSAY ENDERECO
@ nLine,  135 PSAY MUNICIPIO 
@ nLine,  165 PSAY ESTADO
@ nLine,  181 PSAY NUMPAGTOS  Picture TM(NUMPAGTOS,5,0)
@ nLine,  191 PSAY Abs(VALOR) Picture TM(VALOR,16,nDecs)

nLine := nLine + 1

RETURN NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Fir275TotG³ Autor ³   Paulo Augusto       ³ Data ³ 12/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do total Geral                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static FUNCTION Fir275TotG(nLine,nNumTit,nVlCli)

nLine := nLine + 1
@ nLine,  00 PSAY STR0008  //"Total de Pagamentos:"
@ nLine, 180 PSAY  Abs(nNumTit) Picture TM(nNumTit,5,0)
@ nLine, 190 PSAY  Abs(nVlCli) Picture TM(nVlCli,16,nDecs)

nLine := nLine + 1

@ nLine,  00 PSAY Replicate( ".", 220 )
nLine := nLine + 2

RETURN NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Fir275Tot ³ Autor ³   Paulo Augusto       ³ Data ³ 12/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do total por filial                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Fir275Tot(nLine,cFil,nTotFil,nMumTitF)

@ nLine,  00 PSAY Replicate( ".", 220 )
nLine := nLine + 1
@ nLine,  00 PSAY STR0009 + cFil  //"Total da Filial: "
@ nLine, 180 PSAY nMumTitF PICTURE TM(nMumTitF,5,0)
@ nLine, 190 PSAY Abs(nTotFil) PICTURE TM(nTotFil,16,nDecs) //"99,999,999.99"

nLine := nLine + 1
@ nLine,  00 PSAY Replicate( "-", 220 )
nLine := nLine + 1

RETURN NIL
