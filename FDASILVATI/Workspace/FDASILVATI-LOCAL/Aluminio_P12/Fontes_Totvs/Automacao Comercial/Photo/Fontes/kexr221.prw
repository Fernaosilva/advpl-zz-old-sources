#INCLUDE "KEXA220.CH"
#Include "FiveWin.ch"
#Include "Font.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ KexR221  ³ Autor ³ Almeida               ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio que ira listar todos arquivos importados         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Kexr221(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR221()



//		#define STR0083 "Este programa emitira o relatorio dos arquivos"
//		#define STR0084 "Importados"
Local cDesc1      := STR0083
Local cDesc2      := STR0084          
Local cDesc3      := "" 
Local cQuery      := "" 
Local aRegs       := {}  

Private M_PAG     := 1
Private cTamanho  := "G"
Private cString   := "SF2"
//		#define STR0085 "Relatorio de Arquivos Importados"
Private cTitulo   := STR0085
Private cPerg     := ""
Private cWnrel    := "KEXR221"
Private nLastKey  := 0      
//Private aOrdem  := {STR0025,STR0026,STR0027,STR0028}   
//		#define STR0086 "Zebrado"
//		#define STR0087 "Administracao"
Private aReturn   := {STR0086, 1,STR0087, 2, 2, 1, "",1 }  // ("Zebrado", ,"Administracao", , , , "", )
Private nTipo     := 0


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,,,cTamanho,,.F.)

If nLastKey = 27
   Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

//nTipo := IF( aReturn[4]==1,15,18)

RptStatus({|lEnd| ImprGer(cTamanho)},cTitulo)

Set Filter To
If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	ourspool(cWnrel)
Endif
MS_FLUSH()

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ImprGer  ³ Autor ³ Almeida               ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio que ira listar todos arquivos importados         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Kexr221(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImprGer()

Local cDiret      := OemToAnsi(STR0039)    // \RECEBER\
Local nI
Local nTipo       := 0
Local cExtensao   := ""
Local cLetra      := ""

Private cTipo     :=""
Private nI        := 0
Private aDirect   := {}
Private aCabec    := {}
Private aCopro    := {}
Private nFolha  := 0 


aDirect := DIRECTORY(cDiret+"*.BK?")  

If len(aDirect) == 0
	//	#define STR0088 "Nao a arquivos Importados recentemente"
   MsgInfo(STR0088)
   return()
Endif    

SetRegua(Len(aDirect))

For nI:= 1 To Len(aDirect)

    IncRegua()
    nLastKey := Inkey()

    // Defino Tipo de Arquivo        
       cTipo     := aDirect[nI,1]
       nTipo     := Len(aDirect[nI,1])
       cExtensao := substr(aDirect[nI,1],nTipo-2,3)
       cLetra    := IIF(cExtensao=="BKF","S","P")  
       cArquivo  := cLetra+Substr(aDirect[nI,1],1,2)
    
    // Monta uma Matriz com o Cabecalho do Relatorio
       aCabec := KxCabecalho(cArquivo)
    
    // Abro o Arquivo TRB
    // Local cDiret      := OemToAnsi(STR0039)    // \RECEBER\
       dbusearea(.T.,,cDiret+aDirect[nI,1],"TRB",.F.,.F.)        // Abre em modo Exclusivo

    // Monta uma Matriz com os Campos que Compoem o Corpo do Relatorio
       aCorpo := CorpoArq("TRB")   

    // Efetuo a Impressao do Relatorio
       GeraImpr(aCabec,aCorpo)    

    // Fecho o Arquivo Temporario
       TRB->(DbCloseArea())

    IF lEnd
       exit
    Endif

Next         

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GeraImpr | Autor ³ Almeida               ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime o Relatorio                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Kexr221(void)                                              ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³                                                            ³±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±

/*/
Static Function GeraImpr(aCabec,aCorpo)    
            
Local   lImprime:= .f. 
Private nLin    := 80
Private nCol    := 0
Private cReplica:= replicate("-",132)

DbSelectArea("TRB")
Dbgotop() 

While !Eof()
  
      lImprime:=.t. 

      IF lEnd
		   //#define STR0089 "Operacao Cancelada pelo Operador"
         @PROW()+1,001 PSAY  STR0089
         Exit
      EndIf 
 
      If nLin > 58
         Imprime("I")    // Imprime Cabecalho 
      Endif
    	   
      Imprime("M") // Imprime Linhas
 
      TRB->(DBSKIP())          
      
enddo

if lImprime
   nCol   := 0
   nLin   := nLin + 1                    
   @ nLin , nCol psay cReplica 
endif

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Imprime  | Autor ³ Almeida               ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Responsavel pela Impressao das Linhas do Relatorio         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Kexr221(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³    		 ³                             					    		        ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Imprime(opcao)
          
Local nY      := 0 
Local nT      := 0 
Local cColuna := ""
Local nTotal  := 0
Local cReplica:= replicate("-",132)


If Len(aCabec) # 0 .and. opcao ==  "I"

   // Finaliza folha
   if nFolha >= 1
	   nCol   := 0
  	   nLin   := nLin + 1                    
  		@ nLin , nCol psay cReplica 
   endif

   nCol   := 0
   nLin   := 0                    
   nFolha := nFolha + 1 
   @ nLin , nCol psay cReplica  // Inicia cabecalho pontilhado
   nCol := 0
   nLin := nLin + 1            
   @ nLin , nCol psay cTipo           // Nome do Arquivo
   If cPaisloc == "BRA"
      @ nLin , pCol() psay " - "+SX2->X2_NOME     // Nome do Arquivo
   ELSE 
      @ nLin , pCol() psay " - "+SX2->X2_NOMESPA
   ENDIF
	//	#define STR0090 "Data: "
	//	#define STR0091 "Relatorio de Arquivos Importados"
 	//	#define STR0092 "Folha: "
  @ nLin , 112    psay STR0090
   @ nLin , pCol() psay ddatabase
   nLin := nLin + 2            
   @ nLin , 00     psay "KEXR221"
   @ nLin , 55     psay STR0091
   @ nLin , 112    psay STR0092 //"Folha: " 
   @ nLin , pcol() psay nFolha picture "999999" 
   nLin := nLin + 1            
Endif

nCol := 0
nLin := nLin  + 1 

For nY = 1 to Len(aCorpo)
	
	// Posiciona o Cabecalho
	nT := ascan(aCabec,{|x| AllTrim(x[2]) == aCorpo[nY]})
	
	if nT # 0  // Apenas por precaucao
	
		If aCabec[nT][10] == "S"       // Verifica o X3_BROWSE
			
			If opcao ==  "I"          // Imprime Cabecalho
				cColuna:=substr(aCabec[nT][1]+space(100),1,aCabec[nT][4])
			Elseif opcao == "M"       // Imprime Item da Nota Fiscal
				cColuna:= TRB->&(aCorpo[nY])
			Endif
			
			if nCol > 132
				nLin   := nLin + 1
				nCol   := 0
			Endif
			
         If opcao ==  "I"
            @ nLin , nCol psay cColuna 
 			Else
            @ nLin , nCol psay cColuna Picture aCabec[nT][3]
			Endif
			
			// Depois da primeira vez que controla a coluna e esta linha
			nCol := Pcol()+1
			
		Endif

	Endif
	
Next nY


If Len(aCabec) # 0 .and. opcao ==  "I"
   nCol := 0
   nLin := nLin + 1       // Finaliza a Impressao
   @ nLin , nCol psay cReplica
   nCol := 0
   nLin := nLin + 1       // Finaliza a Impressao
Endif

Return(.t.)


