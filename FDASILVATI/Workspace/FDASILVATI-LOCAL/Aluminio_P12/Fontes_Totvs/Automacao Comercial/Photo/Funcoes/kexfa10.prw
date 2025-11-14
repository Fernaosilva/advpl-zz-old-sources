#include "rwmake.ch"
#include "KEXFA10.ch"
#INCLUDE "VKEY.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | KEXFA10  º Autor ³ Kelly Christine    º Data ³  20/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de Entrada que atualiza os Precos de Venda e Atualizaº±±
±±º          ³ o Cabecalho do Protheus com o Emblema da Kodak.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function KEXFA10()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a data limite para importacao do Bisnet, somente  ³
//³ quando o parametro MV_GINT500 estiver vazio.					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local 	dImp := GetMv("MV_GINT500")
Private lRet := .T.

If Empty(dImp)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A importacao do Bisnet podera funcionar por 180 dias (6 meses)  ³
	//³ a partir da data da primeira utilizacao do sistema KRMS			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	dImp := dDataBase + 180
   PutMv("MV_GINT500",DtoC(dImp))   		 	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Emblema da Kodak no Cabecalho do Protheus.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//a:=TiBrowser():New(00,40,400,50,'',oMainwnd)
//a:Navigate('K:\AP5\HTTP\LKODAK.HTM')
    
//Local o
//   o:=TiBrowser():New(60,100,300,202,'',oMainwnd)
//   o:Navigate('\DOCS\MANUAL.PDF')
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica nas Datas a Efetivar das Tabelas 1 a 9, se existem alteracoes  ³
//³ de precos a serem realizadas.                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB0")
dbGoTop()
//dbSetOrder(2) // Data a Efetivar da Tabela 1
DbOrderNickName("KEXSB01")			
If !dbSeek(xFilial("SB0")+DTOS(dDataBase-5),.T.) .And. SB0->B0_DATMP1 <> ddatabase
	dbSelectArea("SB0")
//	dbSetOrder(3) // Data a Efetivar da Tabela 2                          
	DbOrderNickName("KEXSB02")				
	If !dbSeek(xFilial("SB0")+DTOS(dDataBase-5),.T.) .And. SB0->B0_DATMP2 <> ddatabase
		dbSelectArea("SB0")
//		dbSetOrder(4) // Data a Efetivar da Tabela 3                           
		DbOrderNickName("KEXSB03")			
		If !dbSeek(xFilial("SB0")+DTOS(dDataBase-5),.T.) .And. SB0->B0_DATMP3 <> ddatabase
			dbSelectArea("SB0")
//			dbSetOrder(5) // Data a Efetivar da Tabela 4                           
			DbOrderNickName("KEXSB04")			
			If !dbSeek(xFilial("SB0")+DTOS(dDataBase-5),.T.) .And. SB0->B0_DATMP4 <> ddatabase
				dbSelectArea("SB0")
//				dbSetOrder(6) // Data a Efetivar da Tabela 5                          
				DbOrderNickName("KEXSB05")			
				If !dbSeek(xFilial("SB0")+DTOS(dDataBase-5),.T.) .And. SB0->B0_DATMP5 <> ddatabase
					dbSelectArea("SB0")
//					dbSetOrder(7) // Data a Efetivar da Tabela 6                          
					DbOrderNickName("KEXSB06")			
					If !dbSeek(xFilial("SB0")+DTOS(dDataBase-5),.T.) .And. SB0->B0_DATMP6 <> ddatabase
						dbSelectArea("SB0")
//						dbSetOrder(8) // Data a Efetivar da Tabela 7                          
						DbOrderNickName("KEXSB07")			
						If !dbSeek(xFilial("SB0")+DTOS(dDataBase-5),.T.) .And. SB0->B0_DATMP7 <> ddatabase
							dbSelectArea("SB0")
//							dbSetOrder(9) // Data a Efetivar da Tabela 8                          
							DbOrderNickName("KEXSB08")			
							If !dbSeek(xFilial("SB0")+DTOS(dDataBase-5),.T.) .And. SB0->B0_DATMP8 <> ddatabase
								dbSelectArea("SB0")
//								dbSetOrder(10) // Data a Efetivar da Tabela 9                          
								DbOrderNickName("KEXSB09")											
								If !dbSeek(xFilial("SB0")+DTOS(dDataBase-5),.T.) .And. SB0->B0_DATMP9 <> ddatabase
									lRet := .F.
								Endif
							Endif
						Endif
					Endif
				Endif
			Endif
		Endif
	Endif
Endif

// Criacao de ponto de entrada
If ExistBlock("kSigaLoj")
   lRet := ExecBlock("kSigaLoj")
EndIf

// Existem Produtos Pendentes a Atualizar. Confirma Atualizacao de Precos?

If lRet
	If MsgYesNo(STR0001 + Chr(13) + STR0002,STR0003)
		Processa( {|| RunProc()}, STR0004, STR0005) // Aguarde... Atualizando Precos
		MsgInfo(STR0006) // Atualizacao de Precos Encerrada        
	EndIf
Endif
	
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | RunProc  º Autor ³ Kelly Christine    º Data ³  20/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Efetua as alteracoes na Tabela de Precos (SB0).            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Static Function Runproc()

Local nVazio  := 0, dVazio:=CTOD("")
Local lAltSB1 := .F.

dbSelectArea("SB0")
dbGoTop()
DbSetOrder(1)
DbSeek(xFilial("SB0"))
ProcRegua(RecCount()-Recno())

While !Eof() .And. xFilial("SB0") == SB0->B0_FILIAL
    IncProc()
    lAltSB1 := .F.
    
    RecLock("SB0",.F.)
    IF SB0->B0_DATMP1 <= dDataBase .And. !Empty(SB0->B0_DATMP1)
    	 lAltSB1 := .T.
       Replace SB0->B0_PRV1   with SB0->B0_PRTMP1
       Replace SB0->B0_PRTMP1 with nVazio
       Replace SB0->B0_DATMP1 with dvazio
    Endif
    If SB0->B0_DATMP2 <= dDatabase .And. !Empty(SB0->B0_DATMP2)
       Replace SB0->B0_PRV2   with SB0->B0_PRTMP2
       Replace SB0->B0_PRTMP2 with nVazio
       Replace SB0->B0_DATMP2 with dvazio
    Endif
   If SB0->B0_DATMP3 <= dDatabase .And. !Empty(SB0->B0_DATMP3)
       Replace SB0->B0_PRV3   with SB0->B0_PRTMP3
       Replace SB0->B0_PRTMP3 with nVazio
       Replace SB0->B0_DATMP3 with dvazio
    Endif   
    If SB0->B0_DATMP4 <= dDatabase .And. !Empty(SB0->B0_DATMP4)
       Replace SB0->B0_PRV4   with SB0->B0_PRTMP4
       Replace SB0->B0_PRTMP4 with nVazio
       Replace SB0->B0_DATMP4 with dvazio
    Endif                    
    If SB0->B0_DATMP5 <= dDatabase .And. !Empty(SB0->B0_DATMP5)
       Replace SB0->B0_PRV5   with SB0->B0_PRTMP5
       Replace SB0->B0_PRTMP5 with nVazio
       Replace SB0->B0_DATMP5 with dvazio
    Endif                    
    If SB0->B0_DATMP6 <= dDatabase .And. !Empty(SB0->B0_DATMP6)
       Replace SB0->B0_PRV6   with SB0->B0_PRTMP6
       Replace SB0->B0_PRTMP6 with nVazio
       Replace SB0->B0_DATMP6 with dvazio
    Endif
    If SB0->B0_DATMP7 <= dDatabase .And. !Empty(SB0->B0_DATMP7)
       Replace SB0->B0_PRV7   with SB0->B0_PRTMP7
       Replace SB0->B0_PRTMP7 with nVazio
       Replace SB0->B0_DATMP7 with dvazio
    Endif
    If SB0->B0_DATMP8 <= dDatabase .And. !Empty(SB0->B0_DATMP8)
       Replace SB0->B0_PRV8   with SB0->B0_PRTMP8
       Replace SB0->B0_PRTMP8 with nVazio
       Replace SB0->B0_DATMP8 with dvazio
    Endif
    If SB0->B0_DATMP9 <= dDatabase .And. !Empty(SB0->B0_DATMP9)
       Replace SB0->B0_PRV9   with SB0->B0_PRTMP9
       Replace SB0->B0_PRTMP9 with nVazio
       Replace SB0->B0_DATMP9 with dvazio
    Endif
   	Replace SB0->B0_ATUPRC with dVazio
    MsUnlock()

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Atualiza no Cadastro de Produtos o Preco de Venda da Tabela 01.  ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 If lAltSB1
	 	 dbSelectArea("SB1")
	 	 dbSetOrder(1)
	 	 If dbSeek(xFilial("SB1")+SB0->B0_COD)
	 	 	 RecLock("SB1",.F.)
	 	 	 SB1->B1_PRV1 		:= SB0->B0_PRV1 		//  Preco Venda 1
	 	 	 SB1->B1_DTREFP1 	:= dDataBase			//  Data Preco Venda 1
			 MsUnlock()
	 	 Endif
	 Endif
	 dbSelectArea("SB0")
	 dbSkip()
End                   

Return          

