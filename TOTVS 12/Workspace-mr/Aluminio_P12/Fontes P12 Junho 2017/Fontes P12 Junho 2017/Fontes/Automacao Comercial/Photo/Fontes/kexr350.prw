#include "rwmake.ch"      
#include "KEXR350.ch" 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXR350	ºAutor  ³Marcio Domingos     º Data ³  08-24-00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Listagem da Estrutura dos KIT'S                            º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Kelly Christine Lopes                                      º±±
±±º02/08/01  ³ Alteracao das Quebras e Explosao de Estrutura de Produtos. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Sigaloja                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Kexr350()     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local aRegs		:= {}  
Local cDesc1	:= STR0001 //"Relatorio da Estrutura dos KIT'S "
Local cDesc2	:= ""
Local cDesc3	:= ""
Local cQuery	:= "" 
Local cTitulo	:= STR0001   
Local cTamanho  := "G"
Local cString   := "PB5"
Local cWnrel    := "KEXR350"
Local nTipo     := 0

Private nLastKey  := 0
Private aReturn   := {STR0002, 1,"", 1, 2, 1, "",1 } // Normal
Private M_PAG     := 1
Private cPerg     := "KER350"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aRegs,{cPerg,"01",STR0003,STR0003,STR0003,"MV_CH1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(aRegs,{cPerg,"02",STR0004,STR0004,STR0004,"MV_CH2","C",15,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})

ValidPerg(aRegs,"KER350")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,,,cTamanho,,)

If nLastKey == 27 .or. LastKey() == 27
  Return
Endif

If Valtype(aReturn[6]) # "C"
  Return
Endif  

SetDefault(aReturn,cString)

If nLastKey == 27 .or. LastKey() == 27
  Return
Endif

nTipo := IF( aReturn[4]==1,15,18)

RptStatus({|lEnd| LJR350Imp(cTamanho,cTitulo,cTamanho,cWnrel,nLastkey,nTipo)},cTitulo)  // Passando variaveis locais como parametro

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXR350	ºAutor  ³Marcio Domingos     º Data ³  08-24-00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Listagem da Estrutura dos KIT'S                            º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Kelly Christine Lopes                                      º±±
±±º02/08/01  ³ Alteracao das Quebras e Explosao de Estrutura de Produtos. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Sigaloja                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJR350Imp(cTamanho,cTitulo,cTamanho2,cWnrel,nLastkey,nTipo) 

Local aEstrut     := {} 

Local cCabec1     := STR0005 //"    Codigo       Servico                        Quant. Base  Produtos (Estrutura)                       Descricao                                Quantidade  Um"
//                              999999999999999 123456789012345678901234567890 9,999,999.99 123456789012345                            1234567890123456789012345678901234567890 99999,99999  XX
//                    01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567
//                             10        20        30        40        50        60        70        80        90       100       110       120       130       140

Local cCabec2     := ""
Local cNomeProg   := "KEXR350"
Local cChave	  := ""

Local nLin        := 60
Local nRecno	  := 00
Local nRecno2	  := 00
Local nCol		  := 01
Local n			  := 00 
Local nTam		  := 00
Local cKitAtu	  := ""

dbSelectArea("PB5")		//	Cadastro de Kits
dbSetorder(1) 	// PB5_FILIAL+PB5_CODKIT+ PB5_CODPRO
SetRegua(RecCount())

dbSeek(xfilial("PB5")+MV_PAR01,.T.)

While !Eof()	.AND.	xFilial("PB5") == PB5->PB5_FILIAL .AND. ;
				PB5->PB5_CODKIT >= MV_PAR01  .AND. PB5->PB5_CODKIT <= MV_PAR02
    
	IncRegua()	//	Regua de Processamento

    If nlin >= 58     
      nlin := cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,ntipo) 
      nlin += 1
    Else
      @ nLin,00 Psay Replicate("-",220)
      nLin++
    End                                                          
	
	//	Kit Pai
	@ nLin,00		Psay PB5->PB5_CODKIT
    @ nLin,17		Psay PB5->PB5_DESCRI
	cKitAtu	:=	PB5->PB5_CODKIT

	//	Explode a Estrutura do Kit
	While !Eof()	.AND.	xFilial("PB5") == PB5->PB5_FILIAL .AND. ;
					PB5->PB5_CODKIT == cKitAtu
		nLin++
	    If nlin >= 58     
	      nlin := cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,ntipo) 
	      nlin += 1
	    End                                                          
	    
    	@ nLin,38	Psay PB5->PB5_QUANT 	Picture PesqPict("PB5","PB5_QUANT")
	    @ nLin,54	Psay PB5->PB5_CODPRO	
    
	    dbSelectArea("SB1")		//	Cadastro de Produtos
	    dbSetOrder(1)	//	B1_FILIAL + B1_COD
	   	dbSeek(xFilial("SB1")+PB5->PB5_CODPRO)
    
        @ nLin,88	Psay SB1->B1_DESC
        
        dbSelectArea("SG1")		//	Cadastro de Estruturas
		dbSetOrder(1)
		dbSeek(xFilial("SG1")+PB5->PB5_CODPRO)		//	G1_FILIAL+G1_COD+G1_COMP+G1_TRT
	
		While !Eof()	.AND.	xFilial("SG1") == SG1->G1_FILIAL	.AND.;
						SG1->G1_COD == PB5->PB5_CODPRO
			//	O Produto possui Estrutura
			nLin++
		    If nlin >= 58     
		      nlin := cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,ntipo) 
		      nlin += 1
		    End                                                          

			@ nLin,71 Psay	SG1->G1_COMP
		
			dbSelectArea("SB1")		//	Cadastro de Produtos
		    dbSetOrder(1)	//	B1_FILIAL + B1_COD
		   	dbSeek(xFilial("SB1")+SG1->G1_COMP)
    
    	    @ nLin,88 	Psay 	SB1->B1_DESC
            @ nLin,120	Psay	(SG1->G1_QUANT * PB5->PB5_QUANT)	Picture	"@E 99,999,999.999999"
			@ nLin,139	Psay	SB1->B1_UM
			@ nLin,143	Psay	SB1->B1_TIPO
			@ nLin,147	Psay	SB1->B1_GRUPO
			
			dbSelectArea("SG1")
			dbSkip()
		End            
        nLin++    
	    dbSelectArea("PB5")
	    dbSkip()
	End    
	nLin++	
End
Roda(0,"",cTamanho)

If aReturn[5] = 1
   Set Printer TO
   dbCommitAll()
   ourspool(cWnrel)
Endif
MS_FLUSH()
		
Return
