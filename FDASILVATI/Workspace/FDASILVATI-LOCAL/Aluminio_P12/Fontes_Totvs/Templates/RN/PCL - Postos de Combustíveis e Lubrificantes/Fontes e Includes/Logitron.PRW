#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 19/11/99

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BOMBA     ºAutor  ³Rafael P. Rizzatto  º Data ³  15/06/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Programa que le abastecimentos das Bombas Logitron/Gilbarco º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA - Venda Balcao                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function Logitron()    
Local aEmpresa:={}, nPos:=1
Local cArq:="", cPath:=Space(250)

SetPrvt("cCodigo,cReg,cReg1,cCodP,cProd,cTes,cIcm,cTransf,cEMP,cFIL,cLocal")
SetPrvt("cBomb,cNew,nOpen,nTamLin,cBuffer,nBytes,nTotEnc,")

DbUseArea(.T.,, "SIGAMAT.EMP")
While !EOF()
	If !Deleted()
		AADD(aEmpresa, {SIGAMAT->M0_CODIGO, SIGAMAT->M0_CODFIL})
	Endif
	DbSkip()
End
SIGAMAT->(DbCloseArea())

While ! KillApp() //Enquanto o Protheus estiver em funcionamento

	If nPos > Len(aEmpresa) 
		nPos:=1
	EndIf
	RpcSetType(3)
	RpcSetEnv(aEmpresa[nPos,1],aEmpresa[nPos,2],,,,,{"LEG","SL1","SL2","LEI","LEF","SB1","SF4"})

	cEmp := aEmpresa[nPos,1]
	cFil := aEmpresa[nPos,2]

	cArq :=	"ABASTE" + Trim(cEmp) + Trim(cFil) + ".TXT"
	
	nOpen := NIL                                                           

	cPath:=RTrim(GetMv("MV_PATH_IN"))
	If Right(cPath, 1) <> "\"
		cPath := cPath + "\"
	EndIf
	
	nOpen := Fopen(cPath+cArq, 2) //Abre o arquivo que recebe os abastecimentos
	If nOpen == -1 //Se erro na abertura do arquivo
		Sleep(2000)
		nPos++
		// Fechar o ambiente para a empresa atual
		RpcClearEnv()		
		Loop
	Endif
	
	nTamLin   := 28               //Variavel que controla o tamanho da linha
	cBuffer   := Space(nTamLin+2) //Variavel que controlara o pulo de linha
	nBytes    := 0                //Variavel que controla uma linha vazia
	cCodigo   := 1                //Variavel de controle do temporario para nao gerar codigos iguais
	cProd     := Space(1)         //Variavel que pega o Codigo do Temporario no Cadastro de Produtos
	nQtdLitro := 0                //Variavel que controla abastecimentos maiores que mil litros
	cMilhar   := Space(1)         //Variavel para controle da casa dos milhares no abastecimento
	cResLitro := Space(1)         //Variavel para armazenar o total correto em litros do abastecimento
	cCodP     := ""
	cBomb     := ""
	cTes      := ""
	cIcm      := 0
	cLocal    := "" 
	nBytes    := fRead(nOpen,@cBuffer,nTamLin+2) // Le uma linha
	
	DbSelectArea("LEG") 
	DbSetOrder(1)
	
	If Dbseek(xFilial("LEG") + Strzero(cCodigo,10,0)) //Condicao para gerar sempre orcamentos diferentes
		DbSetOrder(1)
		DbGoBottom()
		cCodigo := val(LEG->LEG_CODIGO) + 1
	Endif
	
	While nBytes == nTamLin+2 //Enquanto linha nao for igual a 0, isto e, nenhum abastecimento
	    
	    // AÉCIO
	    // O codigo abaixo foi desenvolvido devido a necessidade de controlar abastecimentos
	    // maiores que 1000 litros, pois estes abastecimentos nao sao enviados
	    // pelo protocolo de comunicacao da automação. 
	    // Rotina esta desenvolvida para usar as mesmas casas decimais vindas da automacao.
	     
	    nQtdLitro := (val(Substr(cBuffer,3,6))/val(Substr(cBuffer,15,4)))*10  // Preco total / Preco unitario = Quantidade (Ltr)
	    
	    If nQtdLitro > 1000
	       cMilhar := Str(Int(nQtdLitro/1000))
	       cResLitro := Alltrim(cMilhar) + Substr(cBuffer,9,6)      
	    else        
           cResLitro := "0"+Substr(cBuffer,9,6)
	    endif
	    
		RecLock("LEG",.T.)    
		LEG->LEG_TOTAPA := Substr(cBuffer,3,6)   //  8  Total a Pagar do abastecimento
		LEG->LEG_LITABA := cResLitro             // Total de litros abastecidos
		LEG->LEG_PREPLI := Substr(cBuffer,15,4)  // 20 Preco por litro
		LEG->LEG_CODBIA := Substr(cBuffer,1,2)  // 30 Codigo do bico de abastecimento
        LEG->LEG_DATACO := Ctod(Substr(cBuffer,19,10)) // 54 Data completa     
        MsUnlock() 
		nBytes  := fRead(nOpen,@cBuffer,nTamLin+2) //Le mais uma linha
		cCodigo := cCodigo + 1 
		
		DbSelectArea("SL1") 
		DbSetOrder(1)
		RecLock("SL1",.T.) 
		cReg1 := RECNO()   //Guarda o numero do registro para posterior controle
		replace SL1->L1_FILIAL  with  cFil
		cNew  := GetSXENum("SL1","L1_NUM") 
		SL1->L1_NUM := cNew
		ConfirmSX8() 
		cNew  := SL1->L1_NUM
		replace SL1->L1_VEND    with "000001"
		replace SL1->L1_CLIENTE with "000001"            
		replace SL1->L1_EMISSAO with LEG->LEG_DATACO
		replace SL1->L1_VLRTOT  with Val(Stuff(LEG->LEG_TOTAPA,5,0,"."))
		replace SL1->L1_VLRLIQ  with Val(Stuff(LEG->LEG_TOTAPA,5,0,"."))
		replace SL1->L1_VALBRUT with Val(Stuff(LEG->LEG_TOTAPA,5,0,"."))
		replace SL1->L1_VALMERC with Val(Stuff(LEG->LEG_TOTAPA,5,0,"."))		
		replace SL1->L1_TIPOCLI with "R"                 
		replace SL1->L1_DTLIM   with LEG->LEG_DATACO
		replace SL1->L1_ENTRADA with Val(Stuff(LEG->LEG_TOTAPA,5,0,"."))
		replace SL1->L1_PARCELA with 01
		replace SL1->L1_CONDPG  with "001"
		replace SL1->L1_FORMPG  with "R$"
		replace SL1->L1_LOJA    with "01"
		replace SL1->L1_CONFVEN with "SSSSSSSNSSSS"
		replace SL1->L1_IMPRIME with "2N"
		replace SL1->L1_COND    with 000
		replace SL1->L1_OPERACA with "O"
		replace SL1->L1_CONDPG  with "001"
		replace SL1->L1_BICO    with LEG->LEG_CODBIA
		MsUnlock() 
		
		DbSelectArea("SL2") 
		DbOrderNickName("SL2PCL3")
		RecLock("SL2",.T.)
		cReg := RECNO()
		SL2->L2_NUM := cNew
		replace SL2->L2_ITEM    with "01"
		replace SL2->L2_QUANT   with Val(Stuff(LEG->LEG_LITABA,5,0,"."))
		replace SL2->L2_VRUNIT  with Val(Stuff(LEG->LEG_PREPLI,2,0,"."))
		replace SL2->L2_VLRITEM with Val(Stuff(LEG->LEG_TOTAPA,5,0,"."))
	    cLocal  := Posicione("LEI",1,xFilial("LEI")+LEG->LEG_CODBIA,"LEI_TANQUE") 
		replace SL2->L2_LOCAL   with cLocal
		replace SL2->L2_UM      with "L"
		replace SL2->L2_BASEICM with SL2->L2_VLRITEM
		replace SL2->L2_TABELA  with "1"                 
		replace SL2->L2_EMISSAO with LEG->LEG_DATACO
		replace SL2->L2_PRCTAB  with Val(Stuff(LEG->LEG_PREPLI,2,0,"."))
		replace SL2->L2_GRADE   with "N"
		replace SL2->L2_FILIAL  with cFil
		replace SL2->L2_VEND    with "000001"
		replace SL2->L2_BICO    with LEG->LEG_CODBIA 
		MsUnlock() 
		
		DbSelectArea("LEF") 
		DbSetOrder(2)
		If DbSeek(xFilial("LEF") + SL2->L2_BICO) 
			cCodP   := LEF->LEF_CODPRO
	    	cProd   := LEF->LEF_DESCRI
			cBomb   := LEF->LEF_BICO
			RecLock("LEF",.F.)
		    LEF->LEF_ENCER  := LEF->LEF_ENCER + SL2->L2_QUANT  
		    LEF->LEF_CORVAL := LEF->LEF_CORVAL + SL2->L2_VLRITEM
			MsUnlock()
		Endif
		
		DbSelectArea("SB1") 
		DbSetOrder(1)
		If DbSeek(xFilial("SB1") + cCodP) 
		    cTes    := SB1->B1_TS     
			cIcm    := SB1->B1_PICM
		Endif
		
		DbSelectArea("SL2")
		DbOrderNickName("SL2PCL3")
		DbGoto(cReg)
		RecLock("SL2",.F.) 
		replace SL2->L2_PRODUTO with cCodP
		replace SL2->L2_DESCRI  with cProd
  		replace SL2->L2_TES     with cTes
	 	replace SL2->L2_VALICM  with SL2->L2_VLRITEM * cIcm / 100
		replace SL2->L2_BICO    with cBomb
		MsUnlock()
		
		DbSelectArea("SL1")
		DbSetOrder(1)
		DbGoto(cReg1)
		RecLock("SL1",.F.)
		replace SL1->L1_VALICM  with SL2->L2_VALICM
		MsUnlock()
		
		DbSelectArea("SF4") 
		DbSetOrder(1)
		If DbSeek(xFilial("SF4") + SL2->L2_TES) 
			DbSelectArea("SL2")
			DbOrderNickName("SL2PCL3")
			DbGoto(cReg)
			RecLock("SL2",.F.) 
			replace SL2->L2_CF with SF4->F4_CF
			MsUnlock()
		Endif
	Enddo
	FClose(nOpen) 
	FErase(cPath+cArq) //Apaga arquivo para pegar novos abastecimentos
	Sleep(4000)         

	DbSelectArea("LEG") 
	DbSetOrder(1)       
	DbSkip()      
	nPos++
	// Fechar o ambiente para a empresa atual
	RpcClearEnv()	
Enddo
DbCloseAll()          
Return(.T.)

