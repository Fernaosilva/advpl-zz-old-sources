#Include "FIVEWIN.Ch"
#Include "TCBROWSE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXF590  ºAutor  ³  Almeida           º Data ³  07/03/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºPrograma  ³Este ponto de entrada tem como objetivo gerar o numero do   º±±
±±º          ³caixa atrelado a filial.                                    º±±
±±º          ³                                                            º±±
±±ºAlteracao ³Sergio Morilo, 05/10/2001                                   º±±
±±º          ³Modificada a variavel cFilial por XFilial("SX5"), pois o nroº±±
±±º          ³da filial nao estava sendo corretamente obtido na geracao doº±±
±±º          ³caixa.                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/            
Function KEXF590(aInLoja)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Checa existencia do ponto de entrada de customizacoes (compatibilizacao com o ERP)			³
//³ caso esse ponto exista em algum cliente com ERP, sera necessario renomear o ponto usado	³
//³ no erp para K + ponto padrao. Assim, ele sera executado apos as rotinas do KRMS.			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lKLJUSRCHV := ExistBlock("KLJUSRCHV")
Local aArea     := GetArea()

Private cInLoja := ""
Private cCaiPadr:= substr(GETMV("MV_CXLOJA"),1,3)
Private cBusChav:= ""
Private cFilAtu := xFilial("SX5")  //cFilial      
Private cFilCha := If(Empty(SM0->M0_CODFIL),"00",SM0->M0_CODFIL) 


/*
dbSelectArea( "SX5" )
if !dbSeek(cFilAtu+"23"+cCaiPadr,.F.)   // Localiza o Caixa Padrao CX1
   dbSeek(cFilAtu+"23"+"CL1",.F.)       // Visto todos os caixas comecarem com a filial
Endif                                     // apenas posicione e faco -1 para chegar no 
                                          // O objetivo e parar no ultimo caixa incluido
dbSkip(-1)                               // para poder determinar o proximo.

if Alltrim(x5_tabela) == "23" .or. len(aInLoja)#0  // Caso exista pelo menos um caixa cadastrado.
	cInLoja  := If(Len(aInLoja)==0,X5_CHAVE,aInLoja[Len(aInLoja)][6])
   cBusChav := SUBSTR(cInLoja,3,1)
else
	cInLoja  := "A"                        // Caso seja o 1 caixa a ser incluido
   cBusChav := "A"
endif
*/

cBusChav := "A"
do while .t.
	if Val_cBusChav()
		exit
	Endif
  	cBusChav := Chr(Asc(cBusChav)+1)
Enddo

cBusChav := cFilCha+cBusChav

RestArea(aArea)

If lKLJUSRCHV
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³o ponto de entrada de customizacoes de erp sera	³
   //³ executado. 												³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   KLJUSRCHV()
EndIf

Return(cBusChav)
****************************************
Static function Val_cBusChav()

Local lRet:= .T.
Local ny  := 0
// Se cBusChav ultrapassou o Z Maisculo entao recomecara do a Minusculo
If	(Asc(cBusChav) < 65 .or. Asc(cBusChav)  > 90 ) .and.;       // fora de A ate Z
   (Asc(cBusChav) < 97 .or. Asc(cBusChav)  > 122 )             
   if Asc(cBusChav) > 90 .and.  Asc(cBusChav) < 97
      cBusChav := "a" 
   Else
      cBusChav := "A"  
   Endif
Endif
          

// Verifica se nao existe numero de serie com a mesma numeracao
dbSelectArea( "SX5" )
dbSeek(cFilAtu+"01",.F.)
do while !eof() .and. Alltrim(X5_TABELA) == "01" 
      if Alltrim(X5_CHAVE) == Alltrim(cBusChav)
         lRet:=.f.    
         exit
      Endif
      DbSkip()
Enddo         
           
// Verifica por seguranca se nao existe o numero evitando duplicacao
// Dentro do Sx e Dentro da Matriz.
dbSelectArea( "SX5" )
if dbSeek(cFilAtu+"23"+cFilCha+cBusChav,.F.)
   lRet:=.F.
Endif

For NY:= 1 TO LEN(AINLOJA)
    If AINLOJA[NY][6] = cFilCha+cBusChav
       lRet:=.F.
    Endif
Next    

Return(lRet)