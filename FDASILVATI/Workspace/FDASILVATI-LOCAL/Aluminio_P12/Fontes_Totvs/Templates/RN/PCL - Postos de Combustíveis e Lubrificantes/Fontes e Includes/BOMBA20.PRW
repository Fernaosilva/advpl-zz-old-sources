#include "rwmake.ch" 
#include "PROTHEUS.CH"

Static lLjNfPafEcf := NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBOMBA     บAutor  ณRodolpho G. Soares  บ Data ณ 15/12/2000  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa que le abastecimentos da Bomba, verifica se houve บฑฑ
ฑฑบ          ณ a baixa do ultimo abastecimento e grava no arquivo de orca บฑฑ
ฑฑบ          ณ     mentos para efetuar a venda balcao no SigaLoja         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA - Venda Balcao                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function Bomba20()
Local aEmpresa		:=	{}
Local aValAb		:=	{}							//Retorno da fun็ใo TpPclValAb que calcula val unitario e total para o abastecimento
Local nPos			:=	1
Local cArq			:=	""
Local cPath		:=	Space(250)
Local cPrcUnt		:=	""      					//Valor Unitario do abastecimento
Local lBlock001	:= ExistBlock("Bomba20001") //Verifica a existencia do Ponto de Entrada Bomba20001
Local lPafEcf		:= .F.
Local lFieldPAF	:= .F. 							//Sinaliza campos obrigat๓rios para operar em PAF-ECF
Local lLEGTANQUE	:= .F.							//verifica a existencia do campo LEG_TANQUE
Local lLEGBOMBA	:= .F.							//verifica a existencia do campo LEG_BOMBA
Local lLEGPAFMD5	:= .F.							//verifica a existencia do campo LEG_PAFMD5
Local cPafMD5		:= ""
Local nRecno		:= 0							//recno do registro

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
	Endif
	RpcSetType(3)
	RpcSetEnv(aEmpresa[nPos,1],aEmpresa[nPos,2],,,,,{"LEG","SL1","SL2","LEI","LEF","SB1","SF4"})

    //Sinaliza quando modo PAF-ECF
    lPafEcf	:= T_IsPAFRet()
	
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
	Conout(Replicate('-',50))
	Conout(" BOMBA 20 - 1 - Abastecimento Encontrado : Inicio do processamento ")
	nTamLin		:= 69               //Controla o tamanho da linha
	cBuffer		:= Space(nTamLin+2) //Controlara o pulo de linha
	nBytes		:= 0                //Controla uma linha vazia
	cCodigo		:= 1                //Controle do temporario para nao gerar codigos iguais
	cProd		:= Space(1)         //Pega o Codigo do Temporario no Cadastro de Produtos
	cResLitro	:= Space(1)         //Total correto em litros do abastecimento
	cCodP		:= ""				//Codigo do produto
	cBomb		:= ""				//Bomba do abastecimento
	cTes		:= ""				//TES do item
	nIcm		:= 0				//Icm do item
	cLocal		:= ""				//Local/Armazem do item
	nEncerrAtu	:= 0  				//Encerrante no momento do abastecimento
	cBico		:= "" 				//Bico
	cTotapa		:= ""               //Total a pagar
	
	nBytes    := fRead(nOpen,@cBuffer,nTamLin+2) // Le uma linha
	
	DbSelectArea("LEG")
	LEG->(DbSetOrder(1))
	
	//Verifica se possui os campos necessแrios para operar em PAF-ECF(Off-line)
	If lPafEcf .AND. (LEG->(FieldPos("LEG_NUM")) > 0) .AND. (LEG->(FieldPos("LEG_ENCLEF")) > 0)
		lFieldPAF := .T.		
	EndIf
	
	lLEGTANQUE	:= IIf( LEG->(FieldPos("LEG_TANQUE")) > 0 ,.T.,.F.)
	lLEGBOMBA	:= IIf( LEG->(FieldPos("LEG_BOMBA")) > 0 ,.T.,.F.)
	lLEGPAFMD5	:= IIf( LEG->(FieldPos("LEG_PAFMD5")) > 0 ,.T.,.F.)
	                          
	If LEG->(Dbseek(cFil + StrZero(cCodigo,10,0)))
		LEG->(DbSetOrder(1))
		LEG->(DbGoBottom())
		cCodigo := val(LEG->LEG_CODIGO) + 1
	Endif
	
	While nBytes == nTamLin+2
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPonto de Entrada para manipular a linha corrente do arquivo 	ณ
		//ณgerado pelo concentrador.									ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If lBlock001
			cBuffer := ExecBlock("Bomba20001", .F., .F., {cBuffer})
		EndIf
		
		aValAb  := TpPclValAb( cBuffer )
		cPrcUnt := aValAb[1]
		cTotapa := aValAb[2]

		cResLitro:= StrZero(Val(Substr(cBuffer,14,6)),7,0)		
		cBico	:= Substr(cBuffer,30,2) 	//Codigo do bico de abastecimento

		If !T_TpPcValTab( "LEF", cBico ) //Verifica se existe registro do bico na tabela LEF		
			Conout("BOMBA20 - Nใo foi localizado o Bico:"+cBico+" na tabela LEF")		
			T_GeraAltLEF( .T. , @cBico , @cCodP, @cProd , @cBomb , @nEncerrAtu, @cResLitro, @cTotapa)
		Else
			T_GeraAltLEF( .F. , @cBico , @cCodP, @cProd , @cBomb , @nEncerrAtu, @cResLitro, @cTotapa)					
		EndIf	
					
		//Nใo gera or็amento quando Off-Line
		RecLock("LEG",.T.)    // Inclui um registro novo e trava
		nRecno := LEG->(Recno())		
		
		//Passou a armazenar a Filial em Ambiente PAF-ECF
		If lPafEcf 
			LEG->LEG_FILIAL := cFil					 // Filial	
		EndIf		
		LEG->LEG_CODIGO := Strzero(cCodigo,10,0) //Codigo sequencial dos abastecimentos
		LEG->LEG_SEQUE  := Substr(cBuffer,2,3)   //Sequencia mandada pela bomba
		LEG->LEG_TOTAPA := cTotapa				 // 8  Total a Pagar do abastecimento
		LEG->LEG_LITABA := cResLitro             // Total de litros abastecidos
		LEG->LEG_PREPLI := cPrcUnt				 //	Preco por litro
		LEG->LEG_CODBIT := Substr(cBuffer,24,2)  // 24 Codigo de bits que representa, virgula do total, virgula dos litros, virgula do Preco p/lt, Abast. em Bombas Mecanicas
		LEG->LEG_CONDEA := Substr(cBuffer,26,4)  // 26 Contado de tempo de abastecimento
		LEG->LEG_CODBIA := cBico				 // 30 Codigo do bico de abastecimento
		LEG->LEG_DIATER := Substr(cBuffer,32,2)  // 32 Dia que terminou o abastecimento
		LEG->LEG_HORTER := Substr(cBuffer,34,2)  // 34 Hora que terminou o abastecimento
		LEG->LEG_MINTER := Substr(cBuffer,36,2)  // 36 Minuto que terminou o abastecimento
		LEG->LEG_CHECKS := Substr(cBuffer,38,2)  // 38 Checksum
		LEG->LEG_ENCERR := Substr(cBuffer,43,9)  // 43 Encerran
		LEG->LEG_DATACO := Ctod(Substr(cBuffer,54,10)) // 54 Data completa
		LEG->LEG_HORACO := Substr(cBuffer,65,5)  // 65 Hora completa
		//Campos para tratamento de PAF-ECF
		If lFieldPAF
			LEG->LEG_ENCLEF	:= nEncerrAtu			 // Encerrante corrente, calculado com base na tabela LEF( Ex.: LEG_ENCLEF = LEF_ENCER + LitrosAbastecidos )
			LEG->LEG_NUM	:= "P"					 // Sinaliza Abastecimento Pendente *** Necessแrio tamb้m no ato de ordenar os registros( Afericao(LEG_NUM = 0), Pendente,
		ElseIf lPafEcf
			Conout("BOMBA20 - Nใo foram localizados campos para controle do PAF-ECF: LEG_ENCLEF,LEG_NUM")
		EndIf
		
		If lLEGBOMBA .AND. lLEGTANQUE
			If T_TpPcValTab("LEI",cBico)
				RecLock("LEG",.F.)
				LEG->LEG_TANQUE	:= LEI->LEI_TANQUE
				LEG->LEG_BOMBA	:= LEI->LEI_BOMBA
				LEG->(MsUnlock())
			EndIf
		Else
			Conout("BOMBA20 - Nใo foram localizados campos de controle: LEG_TANQUE,LEG_BOMBA")	
		EndIf
				
		LEG->(MsUnlock())
		
		If lFieldPAF .AND. lLEGPAFMD5
			LEG->(DbGoto(nRecno))
			cPafMD5 := T_TpMD5LEG(.F.,"LEG")
			RecLock("LEG",.F.)
			LEG->LEG_PAFMD5 := cPafMD5
			LEG->(MsUnlock())
		Else
			Conout("BOMBA20 - Nใo foi localizado campos LEG_PAFMD5")	
		EndIf
		
		nBytes  := fRead(nOpen,@cBuffer,nTamLin+2)
		cCodigo := cCodigo + 1

		//Quando PAF-ECF nใo deve gerar or็amento, abastecimento serแ importado da tabela LEG
		If !lPafEcf		
			DbSelectArea("SL1")
			SL1->(DbSetOrder(1))
			RecLock("SL1",.T.)
			cReg1 := SL1->(RECNO())
			replace SL1->L1_FILIAL  with  cFil
			cNew  := GetSXENum("SL1","L1_NUM")
			SL1->L1_NUM := cNew
			ConfirmSX8()
			cNew  := SL1->L1_NUM
			replace SL1->L1_VEND    with SuperGetMV("MV_VENDPAD",,"000001")
			replace SL1->L1_CLIENTE with SuperGetMV("MV_CLIPAD",,"000001") 
			replace SL1->L1_EMISSAO with LEG->LEG_DATACO
			replace SL1->L1_VLRTOT  with Val(Stuff(LEG->LEG_TOTAPA,5,0,"."))
			replace SL1->L1_VLRLIQ  with Val(Stuff(LEG->LEG_TOTAPA,5,0,"."))
			replace SL1->L1_VALBRUT with Val(Stuff(LEG->LEG_TOTAPA,5,0,"."))
			replace SL1->L1_VALMERC with Val(Stuff(LEG->LEG_TOTAPA,5,0,"."))
			replace SL1->L1_TIPOCLI with "R"
			replace SL1->L1_DTLIM   with LEG->LEG_DATACO
			replace SL1->L1_ENTRADA with Val(Stuff(LEG->LEG_TOTAPA,5,0,"."))
			replace SL1->L1_PARCELA with 01
			replace SL1->L1_CONDPG  with SuperGetMV("MV_CONDPAD",,"001")
			replace SL1->L1_FORMPG  with "R$"
			replace SL1->L1_LOJA    with SuperGetMV("MV_LOJAPAD",,'01')
			replace SL1->L1_CONFVEN with "SSSSSSSNSSSS"
			replace SL1->L1_IMPRIME with "2N"
			replace SL1->L1_COND    with 000
			replace SL1->L1_OPERACA with "O"
			replace SL1->L1_BICO    with LEG->LEG_CODBIA
			SL1->(MsUnlock())
			
			DbSelectArea("SL2")
			SL2->(DbOrderNickName("SL2PCL3"))
			RecLock("SL2",.T.)
			cReg := SL2->(RECNO())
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
			replace SL2->L2_VEND    with SuperGetMV("MV_VENDPAD",,"000001")
			replace SL2->L2_BICO    with LEG->LEG_CODBIA
			SL2->(MsUnlock())
			
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			If DbSeek(xFilial("SB1") + cCodP)
				cTes    := SB1->B1_TS
				nIcm    := SB1->B1_PICM
			EndIf

			If Empty(AllTrim(cTes)) //deve preencher com a TES padrใo pois na hora q sobe a venda ocorre erro por falta da TES
				cTes	:= SuperGetMV("MV_TESSAI",,"501")
			Endif
		
			If !(nIcm > 0) //insere valor de icms padrใo
				nIcm	:= SuperGetMV("MV_ICMPAD",,18)
			EndIf			
			
			DbSelectArea("SL2")
			SL2->(DbOrderNickName("SL2PCL3"))
			SL2->(DbGoTo(cReg))
			RecLock("SL2",.F.)
			replace SL2->L2_PRODUTO with cCodP
			replace SL2->L2_DESCRI  with cProd
			replace SL2->L2_TES     with cTes
			replace SL2->L2_VALICM  with (SL2->L2_VLRITEM * nIcm) / 100
			replace SL2->L2_BICO    with LEG->LEG_CODBIA
			SL2->(MsUnlock())
			
			DbSelectArea("SL1")
			SL1->(DbSetOrder(1))
			SL1->(DbGoTo(cReg1))
			RecLock("SL1",.F.)
			replace SL1->L1_VALICM  with SL2->L2_VALICM
			SL1->(MsUnlock())
			
			DbSelectArea("SF4")
			SF4->(DbSetOrder(1))
			If SF4->(MsSeek(xFilial("SF4") + SL2->L2_TES))
				DbSelectArea("SL2")
				SL2->(DbOrderNickName("SL2PCL3"))
				SL2->(DbGoTo(cReg))
				RecLock("SL2",.F.)
				replace SL2->L2_CF with SF4->F4_CF
				SL2->(MsUnlock())
			Endif
		EndIf
	Enddo
	FClose(nOpen)        
	FErase(cPath+cArq)
	Sleep(4000)
	
	DbSelectArea("LEG")
	LEG->(DbSetOrder(1))
	LEG->(DbSkip())
	nPos++
	RpcClearEnv()	
	Conout(" BOMBA 20 - 2 - Fim do processamento de Abastecimento")
	Conout(Replicate('-',50))	
Enddo
DbCloseAll()

Return .T.


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTpPclValAb  บAutor  ณVendas Cliente 	 บ Data ณ 18/01/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa que ajusta o valor unitario do litro de combus-   บฑฑ
ฑฑบ          ณ tivel ao valor total X qtde 					              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA - Venda Assistida                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TpPclValAb( cBuffer )             
Local aRetVal	 := {}	//Retorno com os valores da fun็ใo
Local cTotal	 := ""  //Valor Total do abastecimento 
Local cTotalTXT:= ""  //Valor Total vindo do TXT (cBuffer)
Local cPicTotal:= PesqPict("SL2","L2_VLRITEM")  // Variavel contendo mascara do campo L1_VLRTOT
Local cPrcUnt	 := ""	//Preco Unitario formatado
Local cProduto	 := ""	//C๓digo do Produto
Local cBico	 := ""	//Bico do abastecimento
Local nPrcUnt  := 0 	//Valor do preco unitแrio
Local nTotal	 := 0	//Valor Total
Local lFRTECF13:= ExistBlock("FRTECF13") // PE para indicar se o ECF faz o arredondamento (.T.) ou truncamento (.F.) dos valores.
Local lStImp13	 := .F. // Verifica se o ECF tem Arredondamento

nPrcUnt:= (Val(Substr(cBuffer,8,6))/Val(Substr(cBuffer,14,6)))  // Preco total / Quantidade (Ltr) = Preco unitario
cBico	:= Substr(cBuffer,30,2) 	//Codigo do bico de abastecimento

If lFRTECF13
	If T_TpPcValTab("LEF",cBico)
		cProduto := LEF->LEF_CODPRO
	Else
		cProduto := "PRODUTO NรO ENCONTRADO"  //Nใo achou o bico na tabela LEF
	EndIf
EndIf

lStImp13 := lFRTECF13 .AND. ExecBlock("FRTECF13",.F.,.F.,{ cProduto, nPrcUnt, Val(Substr(cBuffer,14,6)) }) //CodProduto , Preco Unitario, Qtde
If lStImp13  
	nPrcUnt	 := Round(nPrcUnt,4)
Else
	nPrcUnt	 := NoRound(nPrcUnt,4)
EndIf

nPrcUnt  := Val(StrTran(AllTrim(Transform(nPrcUnt,"@E 999999.9999")),",",""))
cPrcUnt  := AllTrim(Str(nPrcUnt))

//Verifica a quantidade pois o campo somente aceita 4 caracteres - Qualquer alteracao no tamanho do campo LEG_PREPLI deve-se alterar esta condicao 
If Len(cPrcUnt) > 4 
	cPrcUnt := SubStr(cPrcUnt,1,4)
	nPrcUnt := Val(cPrcUnt)
EndIf

//Confere o valor calculado com o valor encontrado no cBuffer ( que veio do TXT )
If cPrcUnt == Substr(cBuffer,20,4)
	cPrcUnt := Substr(cBuffer,20,4)
Else
	Conout(" Bomba20 - Valor Unitario calculado nใo corresponde a valor encontrado no arquivo ")
	Conout(" Bomba20 - Com isso valor unitario foi alterado. Verificar !!! ")
EndIf

nTotal := ( (Val(Substr(cBuffer,14,6))/1000) * (nPrcUnt/ 1000))
If lStImp13
	nTotal	:= Round(nTotal,2)        	// Total calculado do abastecimento
Else
	nTotal	:= NoRound(nTotal,2)        // Total calculado do abastecimento
EndIf

cTotalTXT	:= Substr(cBuffer,8,6)   	//Total a Pagar do abastecimento que vem do TXT
If  !(nTotal == (Val(cTotalTXT)/100))  //Compara o valor calculado com o valor do TXT
	cTotal := AllTrim(Transform(nTotal,cPicTotal))
Else
	cTotal := AllTrim(Transform((Val(cTotalTXT)/100),cPicTotal))
EndIf	

cTotal := StrTran(cTotal,'.','')
cTotal := StrTran(cTotal,',','')	
cTotal := StrZero(Val(Substr(cTotal,1,6)),6,0)

Aadd(aRetVal,cPrcUnt)
Aadd(aRetVal,cTotal)

Return aRetVal

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTpPcValTab บAutor  ณVendas Cliente 	 บ Data ณ 18/01/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa que ajusta o valor unitario do litro de combus-   บฑฑ
ฑฑบ          ณ tivel ao valor total X qtde 					              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA - Venda Assistida                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function TpPcValTab( cTabela, cBico )
Local nIndice := 0 		//Indice da tabela LEF
Local cIndPesq:= ""		//Indice da pesquisa
Local cFilLEI := ""		//Filial da tabela LEI
Local lRet 	  := .F.    //Retorno da fun็ใo

DEFAULT cTabela := ""
DEFAULT cBico 	:= ""

//Primeiro atualiza LEF para salvar na LEG o valor corrente do encerranre com base na tabela LEF 
//e nใo no retorno da bomba com duas casas decimais armazenado no campo (LEG->LEG_ENCERR)
//Amarra aqui o c๓digo do Produto, se nใo tiver LEF nใo tem cod de produto e nใo registra o item, 
//fazer uma melhoria aqui gerando um alerta(conout) e quem sabe pesquisar na LEI

If !Empty(AllTrim(cTabela)) .AND. !Empty(AllTrim(cBico))

	DbSelectArea(AllTrim(cTabela))
	If AllTrim(cTabela) == "LEF"
		nIndice := 2 //Filial + Bico da Bomba + Codigo Produto
		cIndPesq:= xFilial(cTabela) + cBico
		
	ElseIf	AllTrim(cTabela) == "LEI"
        
		If T_IsPAFRet()
			//Pesquisa a filial da tabela LEI pois posteriormente, no fonte TPLPCLPAF, a pesquisa e
			//efetuada a partir da filial da tabela LEG que ้ exclusiva
			
			If FindFunction("LjxEMod") //fun็ใo do lojxfune para que seja verificado o tipo de compartilhamento das tabelas
				If !LjxEMod("LEI") //Retorna .T. qdo tabela "C"ompartilhada e .F. qdo "E"xclusiva
					cFilLEI := xFilial("LEI")
				Else
					cFilLEI := xFilial("LEF")
				EndIf
			Else
				DbSelectArea("SX2")
				SX2->(DbSetOrder(1)) 		
				If SX2->(MsSeek("LEI")) 
					If SX2->X2_MODO == "E"
					   cFilLEI := xFilial("LEI")
					Else
					   cFilLEI := xFilial("LEF")
					EndIf
				EndIf
			EndIf	
		Else
			cFilLEI := xFilial("LEI")
		EndIf

		nIndice := 1 //Filial + Bico + Tanque
		cIndPesq:= cFilLEI + cBico
	EndIf

	&(cTabela)->(DbSetOrder(nIndice))
	lRet := (&(cTabela)->(MsSeek(cIndPesq)))
EndIf	
	
Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGeraAltLEF   บAutor  ณVendas Cliente 	 บ Data ณ 18/01/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa que ajusta o valor unitario do litro de combus-   บฑฑ
ฑฑบ          ณ tivel ao valor total X qtde 					              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA - Venda Assistida                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function GeraAltLEF( lInclui, cBico , cCodProduto, cProduto , cBomba , nEncerrAtu, cLitrosAb, cTotalAb)
Local lRet := .F.

If lInclui
	If T_TpPcValTab( "LEI", cBico )
		RecLock("LEF", .T.)
		REPLACE LEF_FILIAL	WITH LEI->LEI_FILIAL
		REPLACE LEF_CODPRO	WITH LEI->LEI_PROD
		REPLACE LEF_DESCRI 	WITH LEI->LEI_DESCPR
		REPLACE LEF_BICO   	WITH LEI->LEI_BICO
		REPLACE LEF_ENCER	WITH Val(Stuff(cLitrosAb,5,0,"."))
		REPLACE LEF_CORVAL	WITH Val(Stuff(cTotalAb,5,0,"."))
		LEF->(MsUnlock())
		lRet := .T.
	Else
		Conout("BOMBA20 - Nใo foi localizado o Bico:"+cBico+" na tabela LEI")
	EndIf
Else
	//a tabela foi anteriormente posicionada pela fun็ใo TpPcValTab
	// mas para garantir que nao ocorra erro verifico a area e reposiciono
	If !Select("LEF") > 0
		DbSelectArea("LEF")
	EndIf
	
	LEF->(DbSetOrder(2)) //Filial + Bico da Bomba + Codigo Produto
	LEF->(MsSeek(xFilial("LEF") + cBico))	
	RecLock("LEF",.F.)
	nEncerrAtu		:= LEF->LEF_ENCER + Val(Stuff(cLitrosAb,5,0,"."))
	LEF->LEF_ENCER  := nEncerrAtu
	LEF->LEF_CORVAL := LEF->LEF_CORVAL + Val(Stuff(cTotalAb,5,0,".")) 
	LEF->(MsUnlock())
	lRet := .T.
Endif

If T_TpPcValTab("LEI",cBico)
	cBomba  := LEI->LEI_BOMBA
EndIf

If lRet
	cCodProduto	:= LEF->LEF_CODPRO
	cProduto   	:= LEF->LEF_DESCRI	
	nEncerrAtu		:= LEF->LEF_ENCER
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณIsPAFSet   บAutor  ณVendas Cliente 	 บ Data ณ 22/02/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa que seta variavel do paf			   			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA - Venda Assistida                                 บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function IsPAFSet()
	lLjNfPafEcf := FindFunction("LjNfPafEcf") .AND. LjNfPafEcf(SM0->M0_CGC)
Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณIsPAFRet   บAutor  ณVendas Cliente 	 บ Data ณ 22/02/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa que verifica variavel do paf   			  		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA - Venda Assistida                                 บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function IsPAFRet()

If !ValType( lLjNfPafEcf ) == "L"
	T_IsPAFSet()
EndIf

Return lLjNfPafEcf
