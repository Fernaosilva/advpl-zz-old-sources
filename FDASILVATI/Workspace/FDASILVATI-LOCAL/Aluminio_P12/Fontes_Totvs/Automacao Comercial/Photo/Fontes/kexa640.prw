#INCLUDE "Rwmake.ch" 
#INCLUDE "KEXA640.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA640   º Autor ³ Ronaldo Ricardo    º Data ³  27/12/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica a promocao em relacao ao produto                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cCodProd - Codigo do Produto                               º±±
±±º          ³ nQuantPa2- Quantidade                                      º±±
±±º          ³ cCliente - Cliente                                         º±±
±±º          ³ cLoja    - Loja do Cliente                                 º±±
±±º          ³ nValorInf- Preco de tabela do produto                      º±±
±±º          ³ .T.      - Indica que o produto pertence a um envelope     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorna   ³ Uma Array com as seguintes Caracteristicas                 º±±
±±º          ³ 1,1 - (D) - Promocao por Porcentabem %                     º±±
±±º          ³   1,2     - Valor com a Promocao                           º±±
±±º          ³   1,4     - Retorna o %                                    º±±
±±º          ³                                                            º±±
±±º          ³ 1,1 - (V) - Promocao por Valor                             º±±
±±º          ³    1,2    - Valor do Promocao                              º±±
±±º          ³                                                            º±±
±±º          ³ 1,1 - (B) - Recebe um Brinde                               º±±
±±º          ³    1,2    - Valor do Brinde                                º±±
±±º          ³    1,3    - Utilizado p/ Brinde retorna o produto do       º±±
±±º          ³             utilizado como brinde                          º±± 
±±º          ³    1,4    - Quantidade Minima de Brinde                    º±±
±±º          ³                                                            º±±
±±º          ³ 1,1 - (N) - Nao Existe nenhum tipo de Promocao             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlmeida     ³08/01/01³      ³Caso o cliente seja contemplado com mais  º±±
±±º            ³        ³      ³de uma promocao sera aberto uma tela para º±±
±±º            ³        ³      ³o usuario definir as promocoes que entra- º±±
±±º            ³        ³      ³ram p/ este cliente. Incorporou a chamada º±±
±±º            ³        ³      ³desta funcao nos pontos kexg040, kexa640, º±±
±±º            ³        ³      ³kexg020, lj220cit.                        º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³06.07.05³083809³Na venda Balcao Kits com dois itens promo-³±±
±±³            ³        ³      ³cionais, a promocao estava sendo aplicada ³±±
±±³            ³        ³      ³somente para o segundo item.              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function KEXA640(cCodProd,nQuantPA2,cCliente,cLoja,nValorInf,lEnvelope)

Local aSetKey  := GetTecla() // Grava teclas e Limpa
Local nColVend := 0

Private cCodProd,nQuantPA2,cCliente,cLoja,nValorInf,lEnvelope
Private aArea  	  := GetArea()
Private aAreaB0	  := {}
Private aAreaB1	  := {}
Private lBrinde     := .F.
Private lDescon     := .F.
Private lVlUnit     := .F.
Private nDesc       := 0
Private nPerDesc    := 0
Private lPrimVez2   := .T.
Private cProduto    := Space(15)
Private nValDes     := 0
Private nPerDes     := 0
Private lVerCli     := .F.
Private lVerPro     := .F.
Private nQtBrinde   := 0
Private nTotBrin    := 0
Private aRetPromo   := {}
Private cContempla  := ""
Private nValUni     := 0
Private aCampos     := {}
Private yi          := 0
Private aArqTmp     := {}
Private aTam        := {}
Private lJaneCont   :=.F. 
Private odupdlg
Private cPromFat    := GetNewPar("MV_PROMFAT","N")    //Aplica promocao para clientes com faturamento em batch 
Private cPromTod    := GetNewPar("MV_PROMTOD",.F.)    //Abre tela de Promocao quando for apenas um item promocional.
Private nOpc 		:= 1
Private _lTrunca  := GetNewPar("MV_KTRUNCA",.F.)		//Parametro que define se ira truncar o calculo do desconto. Ex: 0,525 - truncado para 0,52
Private cVendProm   := ""  // vendedor do item para buscar promocao exclusiva - Canalle 13/01/05

DbSelectArea("SB1")
aAreaB1:= GetArea()

DbSelectArea("SB0")
aAreaB0:= GetArea()

If Alltrim(FunName())$("KEXA160|KEXA161")
   If !(Upper(Alltrim(cPromFat)) == "S" .And. Upper(Alltrim(SA1->A1_FATBAT)) == "S")
       Aadd(aRetPromo,{"N",0,"",0})                                     
       RestArea(aArea) 
       GetTecla(aSetKey)	//Retorna todas as teclas conforme matriz aKey		       
       Return(aRetPromo)
   Endif     
Else
   If lEnvelope
      If Upper(Alltrim(cPromFat)) == "S" .And. Upper(Alltrim(SA1->A1_FATBAT)) == "S"
         Aadd(aRetPromo,{"N",0,"",0})                                     
         RestArea(aArea)
	      GetTecla(aSetKey)	//Retorna todas as teclas conforme matriz aKey		       
         Return(aRetPromo)
      Endif     
   Endif
Endif
        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a Extrutura do Arquivo Temporairo           ³
//³com base no PA9.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("PA9")
aTam:=TamSX3("PA1_OK")
AADD(aArqTmp,{"TRB_OK","C",aTam[1],aTam[2]})
aTam:=TamSX3("PA9_PROMO")
AADD(aArqTmp,{"TRB_PROMO","C",aTam[1],aTam[2]})
aTam:=TamSX3("PA9_DESCRI")
AADD(aArqTmp,{"TRB_DESCRI","C",aTam[1],aTam[2]})
aTam:=TamSX3("PB3_DESCON")
AADD(aArqTmp,{"TRB_DESCON","N",aTam[1],aTam[2]})
aTam:=TamSX3("PB3_VLUNIT")
AADD(aArqTmp,{"TRB_VLUNIT","N",aTam[1],aTam[2]})
aTam:=TamSX3("PB3_PRODBR")
AADD(aArqTmp,{"TRB_PRODBR","C",aTam[1],aTam[2]})
aTam:=TamSX3("PB3_QTDEBR")
AADD(aArqTmp,{"TRB_QTDEBR","N",aTam[1],aTam[2]})

// Cria Arquivo Temporario com  os Campos
cNomeArq:=CriaTrab(aArqTmp)
dbUseArea( .T.,, cNomeArq, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define cContempla tipo de Promocao de acordo com  ³
//³com origem da Cham.onde PA9_TIPO - A Venda Balcao ³
//³                                   V Venda Rapida ³
//³                                   T Todas as Vend³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
do case
   case Alltrim(FunName()) = "LOJA220"
        cContempla := "T,V"      // Contempla Todas e Venda Rapida
        cVendProm  := cVendLoja  
        
   case Alltrim(FunName()) = "LOJA010"
        cContempla := "T,A"      // Contempla Todos e Venda Balcao
                            
        nColVend := ASCAN(aHeader,{|x| AllTrim(x[2]) == "L2_VEND"})   // busca o vendedor do item
        If nColVend > 0
           cVendProm  := aCols[n, nColVend]
        Endif   
        
   case Alltrim(FunName())$("KEXA160|KEXA161")        
        cContempla := "T,A,V"    // Contempla Todos + Venda Rapida e Balcao                          
        cVendProm  := cVend      
        
   Otherwise
        cContempla := "T,A,V"    // Contempla Todos + Venda Rapida e Balcao                          
Endcase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona o Cliente e o Produto.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1")+cCliente+cLoja)

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+cCodProd)

dbSelectArea("PA9")
dbGoTop()
While  !EOF()
	lVerCli := .F.
	lVerPro := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe promocao para o Cliente.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica por data de Validade e Origem Venda      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (dDataBase >= PA9->PA9_DATA1 .and. dDataBase <= PA9->PA9_DATA2);
		.and. (UPPER(PA9->PA9_TIPO)$cContempla) .And. ;
		(SM0->M0_CODFIL >= PA9->PA9_FIL1 .And. SM0->M0_CODFIL <= PA9->PA9_FIL2)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso o Cliente esteja em Branco                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(PA9->PA9_CLI1) .and. Empty(PA9->PA9_CLI2)
			
			dbSelectArea("PB1")
			dbSetOrder(1)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica o cliente pelo intervalo                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If dbSeek(xFilial("PB1")+PA9->PA9_PROMO+SA1->A1_COD+SA1->A1_LOJA)
				lVerCli := .T.
			Else
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica o cliente por atividade                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Empty(PA9->PA9_ATIV1) .And. Empty(PA9->PA9_ATIV2)
					DbSelectArea("PB1")
					DbSetOrder(2)
					If DbSeek(xFilial("PB1")+PA9->PA9_PROMO+SA1->A1_ATIVIDA)
						lVerCli := .T.
					EndIf
					RetIndex("PB1")
					
				Else
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica o cliente por intervalo de atividade     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If (SA1->A1_ATIVIDA >= PA9->PA9_ATIV1 .And. SA1->A1_ATIVIDA <= PA9->PA9_ATIV2)
						lVerCli := .T.
					EndIf
					
				EndIf
				
			EndIf
			
		Else
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica pelo Cliente                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (SA1->A1_COD+SA1->A1_LOJA >= PA9->PA9_CLI1+PA9->PA9_LOJA1  .and. ;
				SA1->A1_COD+SA1->A1_LOJA <= PA9->PA9_CLI2+PA9->PA9_LOJA2)
				lVerCli := .T.
			EndIF
			
		EndIF
		
		If !lVerCli              // Promocao sobre Cliente
			dbSelectArea("PA9")
			dbSkip()
			Loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o Produto esta cadastrado na promocao.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(PA9->PA9_PROD1) .and. Empty(PA9->PA9_PROD2)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o Produto esta cadastrado no Intervalo³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("PB2")
			dbSetOrder(1)
			If dbSeek(xFilial("PB2")+PA9->PA9_PROMO+SB1->B1_COD)
				lVerPro := .T.
			Else
				IF Empty(PA9->PA9_GRUPO1) .and. Empty(PA9->PA9_GRUPO2)
					dbSelectArea("PB2")
					dbSetOrder(2)
					If dbSeek(xFilial("PB2")+PA9->PA9_PROMO+SB1->B1_GRUPO)
						lVerPro := .T.
					EndIF
				Else
					If (SB1->B1_GRUPO >= PA9->PA9_GRUPO1  .and. SB1->B1_GRUPO <= PA9->PA9_GRUPO2)
						lVerPro := .T.
					EndIF
				EndIf
			EndIf
			
		Else
			
			If (SB1->B1_COD >= PA9->PA9_PROD1  .and. SB1->B1_COD <= PA9->PA9_PROD2)
				lVerPro := .T.
			EndIF
			
		EndIF
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso o registro nao seja uma promocao para o item ³
		//³vai para o proximo registro                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lVerPro           // Promocao sobre Produto
			dbSelectArea("PA9")
			dbSkip()
			Loop
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso o vendedor nao seja o da promocao ou a promo-³
		//³cao nao contemple todos os vendedores pula item   ³   // Canalle 18/01/05 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ             
		If !(Upper(Alltrim(PA9->PA9_VEND)) $ "TODOS|ALL") //Magh 06/07/05 
		//So executa esse IF se a promocao nao for para todos os vendedores - Magh
			If (cVendProm <> PA9->PA9_VEND).OR. Empty(cVendProm)
				dbSelectArea("PA9")
				dbSkip()
				Loop		
			Endif
		Endif
		
		dbSelectArea("PB3")
		dbSetOrder(1)
		
		If dbSeek(xFilial("PB3")+PA9->PA9_PROMO+cCodProd)
			If PB3->PB3_QTDEPR > nQuantPA2
				dbSelectArea("PA9")
				dbSkip()
				Loop
			Else
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gravo em um arquivo temporario todos as promocoes ³
				//³que Contemplam o produto.                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbselectarea("TRB")
				
				RecLock("TRB",.T.)
				TRB->TRB_OK     :=  SPACE(1)
				TRB->TRB_PROMO  :=  PA9->PA9_PROMO   // Promocao
				TRB->TRB_DESCRI :=  PA9->PA9_DESCRI  // Descricao
				TRB->TRB_DESCON :=  PB3->PB3_DESCON  // Desconto
				TRB->TRB_VLUNIT :=  PB3->PB3_VLUNIT  // Valor unitario
				TRB->TRB_PRODBR :=  PB3->PB3_PRODBR  // Produto Brinde
				TRB->TRB_QTDEBR :=  PB3->PB3_QTDEBR  // Quantidade do Brinde
				MsUnlock()
				
			Endif
		Else
			dbSelectArea("PA9")
			dbSkip()
			Loop
		EndIf
	EndIF
	dbSelectArea("PA9")
	dbSkip()
	
EndDO


DbSelectArea("TRB")  
dbGoTop()  

                                          // Parametro MV_PROMTOD ou seja abre a tela em qualquer  
                                          // Instancia Independente do Numero de Promocoes 
If  trb->(Reccount()) > 1 .or. (cPromTod .and. trb->(Reccount()) # 0)

    // Matriz utilizada para Visualizar na Tela o Browse
    
    AADD(aCampos,{"TRB_OK"    , STR001})		//"OK"
    AADD(aCampos,{"TRB_PROMO" , STR002})		//"Promocao"
    AADD(aCampos,{"TRB_DESCRI", STR003})		//"Descricao da Promocao"
    AADD(aCampos,{"TRB_DESCON", STR004})		//"Desconto Aplicado"
    AADD(aCampos,{"TRB_VLUNIT", STR005})		//"Vr. Unitario"
    AADD(aCampos,{"TRB_PRODBR", STR006})		//"Prod.Brinde"
    AADD(aCampos,{"TRB_QTDEBR", STR007})		//"Qtde de Brinde"

    lJaneCont:=.F.
    @ 229,121 To 412,672 Dialog odupdlg Title OemToAnsi(STR008+": "+cCodProd)	//"Escolher a Promocao que sera aplicada no Item "
    @ 1,3 To 71,267
    @ 6,8 TO 66,262 BROWSE "TRB" FIELDS aCampos MARK "TRB_OK" Object oBrwEnv
    @ 74,201 BmpButton Type 1 Action If(Finaliza(),(lJaneCont:=.T.,Close(odupdlg)),Dlgrefresh(odupdlg))
    @ 74,231 BmpButton Type 2 Action (nOpc:= 2,lJaneCont:=.T.,Close(odupdlg))
    
    
    dbSelectArea("TRB")
    dbGoTop()  

    While !TRB->(EOF())
          RecLock("TRB",.f.)
          TRB->TRB_OK  := ThisMark()
          MsUnlock()
          TRB->(dbSkip())
    EndDo

    dbGoTop()
    Dlgrefresh(odupdlg)

    Activate Dialog odupdlg CENTERED VALID lJaneCont


    If nOpc == 2
	    Aadd(aRetPromo,{"N",0,"",0})
	    
		 TRB->(DBCLOSEAREA())
		 Ferase(cNomeArq+".DBF")
		 
       RestArea(aAreaB0)
       RestArea(aAreaB1)
       RestArea(aArea)
       
       GetTecla(aSetKey)	//Retorna todas as teclas conforme matriz aKey		       
		 Return(aRetPromo)
    EndIf


    // Pontera o arquivo trb
    DbselectArea("TRB")
    Dbgotop()
    while !eof()
          IF TRB->TRB_OK == SPACE(2) 
             Exit
          Endif
          TRB->(DBSKIP())
    Enddo

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O trb ja esta posicionado no 1 caso nao tenha     ³
//³outros itens ou no item escolhido.                ³
//³Agora o sistema ira calcular com base neste item  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetPromo:=CalcPromo(cCodProd,nQuantPA2,cCliente,cLoja,nValorInf)

TRB->(DBCLOSEAREA())
Ferase(cNomeArq+".DBF")

RestArea(aAreaB0)
RestArea(aAreaB1)
RestArea(aArea)

GetTecla(aSetKey)	//Retorna todas as teclas conforme matriz aKey		       

Return(aRetPromo)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Finaliza  º Autor ³ Almeida            º Data ³  08/01/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Finaliza a tela de Consultas de Promocoes                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Finaliza()

Local nTotEnc:= 0 
Local lRet   := .t.

DbselectArea("TRB")   
DbGotop()
while !TRB->(eof())
      IF TRB->TRB_OK == SPACE(2) 
         nTotEnc:=nTotEnc+1
      Endif
      TRB->(DBSKIP())
Enddo

Do Case 
   Case nTotEnc = 0 
        MsgInfo(STR009)		//"Favor Informar pelo menos uma Promocao para o Cliente"
        lRet := .F.
   Case nTotEnc = 1
        lRet := .T.
   Case nTotEnc > 1 
        MsgInfo(STR010)		//"Favor apontar apenas uma promocao para o Cliente"
        lRet := .F.
Endcase        

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CalcPromo º Autor ³ Almeida            º Data ³  08/01/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Calcula o Valor da Promocao para o item                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function CalcPromo(cCodProd,nQuantPA2,cCliente,cLoja,nValorInf)

Local nMoeda  := IIf(Type("nMoedaCor")#"U",nMoedaCor,1)
Local nDecs   := MsDecimais(nMoeda)

If   trb->(Reccount())#0  

     dbSelectArea("PB3")
     dbSetOrder(1)
     dbSeek(xFilial("PB3")+TRB->TRB_PROMO+cCodProd)

     dbSelectArea("SB1")
     dbSetOrder(1)
     dbSeek(xFilial("SB1")+PB3->PB3_PRODBR)
                       
     dbSelectArea("SB0")
     dbSetOrder(1)
     dbSeek(xFilial("SB0")+cCodProd)

     do case

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³Calcula o Valor da Promocao utilizando o Desconto ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        Case  !Empty(PB3->PB3_DESCON)

              lPromo    := .T.
              If cPaisLoc == "BRA"
                 nValInt   := nValorInf - (nValorInf * (PB3->PB3_DESCON/100))
                 If _lTrunca
	                nValUni   := NoRound(nValInt,2)
	                nTotIt    := NoRound(nValUni,2) * nQuantPA2 
                 Else
	                nValUni   := Round(nValInt,2)
	                nTotIt    := Round(nValUni,2) * nQuantPA2 
				 EndIf
                 If nTotit <= 0
                    nTotIt := .01
                 Endif    

                 nValUni   := nTotIt / nQuantPA2				 
			  Else 
                 nValUni   := Round(nValorInf - (nValorInf * (PB3->PB3_DESCON/100)),nDecs)			  
	             nTotIt    := nValUni * nQuantPA2                  
			  EndIf	 

              Aadd(aRetPromo,{"D",nValUni,"",PB3->PB3_DESCON})

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³Calcula o Valor unitario.                         ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        Case    !EMPTY(PB3->PB3_VLUNIT)
           
              lPromo    := .T.
              nValUni   := Round(PB3->PB3_VLUNIT,2)
              nTotIt    := Round(PB3->PB3_VLUNIT,2) * nQuantPA2 

              iF nTotit <= 0
                  nTotIt := .01
              Endif    

              nValUni   := Round(nTotIt / nQuantPA2,2)

              Aadd(aRetPromo,{"V",nValUni,"",0})

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³Calcula o Valor para Brinde.                      ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        Otherwise

              lPromo    :=.T.
              lBrinde   :=.T.
              nQtBrinde := Int(nQuantPA2/PB3->PB3_QTDEPR)
              If nQtBrinde > 0
                 nQtBrinde := nQtBrinde * PB3->PB3_QTDEBR
                 If nDecs == 0  //Nao usa casas decimais
                    Aadd(aRetPromo,{"B",IIF(cPaisLoc $ ("SAL|GUA") .And. FunName()$"LOJA220|KEXA160|KEXA161",0,1),PB3->PB3_PRODBR,nQtBrinde})                                  
                 Else 
                    Aadd(aRetPromo,{"B",IIF(cPaisLoc $ ("SAL|GUA") .And. FunName()$"LOJA220|KEXA160|KEXA161",0,0.01),PB3->PB3_PRODBR,nQtBrinde})                                                   
                 EndIf
              EndIf

     Endcase

Endif

If Len(aRetPromo) == 0
   Aadd(aRetPromo,{"N",0,"",0})                                     
EndIf

Return(aRetPromo)