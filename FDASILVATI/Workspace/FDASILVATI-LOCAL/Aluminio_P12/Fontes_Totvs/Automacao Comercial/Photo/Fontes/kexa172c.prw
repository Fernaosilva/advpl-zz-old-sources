#include "rwmake.ch"     
#include "kexa172.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ K172Canc º Autor ³ Marcelo Hruschka   º Data ³  26/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cancela a Baixa de Titulos                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function K172Canc(cCodCli,dData,_nVlrPago,nDinheiro,nCarCre,nCarDeb,nResto,oResto)

Local nDupli := 0 , nY
Local _nVlrNcc := 0
Local _nVlrDes := 0
Local _nVlrJur := 0
Local _nVlrMul := 0
Local _cProxFat := ""

Private aCanBaixa := {}

If _nVlrPago == 0
	MsgInfo(OemToAnsi(STR0003),OemToAnsi(STR0000))
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se exite o orcamento, confere SL1³
//³Se for igual, apaga SL1 e SL2             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SL1")
DbSetOrder(1)
If !DbSeek(xFilial("SL1")+_cFatura)
   MsgInfo(OemToAnsi(STR0051) + _cFatura,OemToAnsi(STR0000))
   Return
Else
   If RecLock("SL1",.F.)
      Delete
      SL1->(MsUnlock())
      SL1->(DbCommit())
   Endif
   DbSelectArea("SL2")
   DbSetOrder(1)
   If DbSeek(xFilial("SL2")+_cFatura)
      If RecLock("SL2",.F.)
         Delete
         SL2->(MsUnlock())
         SL2->(DbCommit())
      Endif
   Endif   
Endif       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga o Titulo do SL4 e SEF              ³
//³Atualiza saldos de clientes, e banco, etc³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SL4")   
DbSetOrder(1)  
If DbSeek(xFilial("SL4")+_cFatura)
   While !SL4->(Eof()) .And. xFilial("SL4") == SL4->L4_FILIAL .And. SL4->L4_NUM == _cFatura
   
		If AllTrim(SL4->L4_FORMA) $ "CH"
			// Apaga SEF que foi gerado                             
			_cBanco   := Substr(SL4->L4_ADMINIS,1,03)
			_cAgencia := Substr(SL4->L4_AGENCIA,1,05)
			_cConta   := Substr(SL4->L4_CONTA  ,1,10)
			_cCheque  := Substr(SL4->L4_NUMCART,1,15) 
			
			DbSelectArea("SEF")
			DbSetOrder(1)
			If DbSeek(xFilial("SEF")+_cBanco+_cAgencia+_cConta+_cCheque)
				If RecLock("SEF",.F.)
					SEF->(DbDelete())
					SEF->(DbUnlock())
				Endif
			Endif
		Endif	
		
      // Atualiza saldo do cliente
		K172SldCli(cCodCli,cLoja,SE5->E5_VALOR)
		
		If RecLock("SL4",.F.)
		   Delete
		   SL4->(MsUnlock())
		   SL4->(DbCommit())
		Endif
		SL4->(DbSkip())
		
	End
Endif		   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca todos os titulos gerados pela baixa, e cancela-os³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_nVlrBaixa := 0 // Valor Sem juros
_nVlrTotal := 0 // Valor com juros

DbSelectArea("SE1")
//DbSetOrder(26)  // Filial + Fatura
DbOrderNickName("KEXSE19")	//ordem nova na 609 e 710
If DbSeek(xFilial("SE1") + _cFatura)
	While !Eof() .and. xFilial("SE1") == SE1->E1_FILIAL .and. _cFatura == SE1->E1_FATURA
	
		If SE1->(Recno()) == _nRecTit   // Nao Apaga, pois e o titulo original
			SE1->(DbSkip())
			Loop
		Endif

		If Alltrim(SE1->E1_TIPO) $ "CC/CD/CO/VA"
	      _nVlrBaixa += SE1->E1_VLRREAL
	      _nVlrTotal += SE1->E1_VLRREAL
		Else		
	      _nVlrBaixa += SE1->E1_VALOR
	      _nVlrTotal += SE1->E1_VALOR
	   EndIf
      
      // Verifica se foi efetuado baixa em dinheiro para algum titulo e cancela-a
      If AllTrim(SE1->E1_TIPO) == IIF(Empty(SE1->E1_MOEDA),GetMV("MV_SIMB1"),GetMV("MV_SIMB"+Alltrim(Str(SE1->E1_MOEDA))))
         DbSelectArea("SE5")
         DbSetOrder(7)  // Filial + Prefixo + Numero + Parcela + Tipo + CliFor + Loja
         If DbSeek(xFilial("SE5") + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO + _cCliLoj)
	         Do While !SE5->(Eof()) .and. SE1->E1_PREFIXO == SE5->E5_PREFIXO .and. SE1->E1_NUM == SE5->E5_NUMERO .and.;
		        SE1->E1_PARCELA == SE5->E5_PARCELA .and. SE1->E1_TIPO == SE5->E5_TIPO
		         
		         
		        If AllTrim(SE5->E5_FATURA) == AllTrim(SE1->E1_FATURA) 
				 	if RecLock("SE5",.F.)
			        	SE5->(DbDelete())
			         	SE5->(DbUnlock())
		         	Endif
		    	Endif
		         
		         SE5->(DbSkip())
	         Enddo
	      Endif   
      Endif
      
      
      DbSelectArea("SE1")
		If Reclock("SE1",.F.)
			SE1->(DbDelete())
			SE1->(DbUnLock())
		Endif
		
		SE1->(DbSkip())
		
	End
Endif

DbSelectArea("SE1")
DbGoTo(_nRecTit)

_cProxFat := KDProxFat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,_cCliLoj,SE1->E1_FATURA)      

// Verifica se foi criado SE5 para desconto, juros ou multa; e apaga-os; ou baixa por dinheiro
DbSelectArea("SE5")
DbSetOrder(7)  // Filial + Prefixo + Numero + Parcela + Tipo + CliFor + Loja
If DbSeek(xFilial("SE5") + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO + _cCliLoj)
	Do While !SE5->(Eof()) .and. SE1->E1_PREFIXO == SE5->E5_PREFIXO .and. SE1->E1_NUM == SE5->E5_NUMERO .and.;
		SE1->E1_PARCELA == SE5->E5_PARCELA .and. SE1->E1_TIPO == SE5->E5_TIPO
		
      	If SE5->E5_TIPODOC $ "MT/JR/DC"
         	If SE5->E5_TIPODOC == "DC"
            	_nVlrBaixa += SE5->E5_VALOR
         	Else
   		   		_nVlrBaixa -= SE5->E5_VALOR
   			Endif
  		Endif	   
   	
		If AllTrim(SE5->E5_FATURA) == AllTrim(SE1->E1_FATURA) 
			If RecLock("SE5",.F.)
				SE5->(DbDelete())
				SE5->(DbUnlock())
			Endif
		Endif		
		SE5->(DbSkip())
		
	Enddo
Endif

// Cancela a baixa do titulo original
DbSelectArea("SE1")
If RecLock("SE1",.F.)                 
	if Empty(AllTrim(_cProxFat))  
		SE1->E1_STATUS  := "A"
		SE1->E1_BAIXA   := Ctod("  /  /  ")
		SE1->E1_FATURA  := ""
	Else
		SE1->E1_STATUS  := "B"
		SE1->E1_BAIXA   := dDataBase
		SE1->E1_FATURA  := _cProxFat                            
	Endif
	SE1->E1_SALDO   := SE1->E1_SALDO + _nVlrBaixa
	SE1->E1_JUROS   := 0
	SE1->E1_MULTA   := 0
	SE1->E1_DESCONT := 0
	SE1->E1_MOVIMEN := dDataBase
	SE1->E1_VALLIQ  := SE1->E1_VALLIQ - _nVlrTotal
	SE1->(DbUnlock())
Endif

DbCommitAll()

If lFiscal .And. cPaisLoc == "BRA" .And. FunName()$"#KEXA170|#KEXA172"

		KEXF120(xNumCaixa(), SA6->A6_AGENCIA, SA6->A6_NUMCON,,,,"SG",,_nVlrPago,,,"SANGRIA",,,.F.)

EndIf

MsgInfo(OemToAnsi(STR0005) + OemtoAnsi(STR0058) + AllTrim(Transform(_nVlrBaixa,"@E 9,999,999,999.99")), OemToAnsi(STR0000)) // Cancelamento efetuado com sucesso. Valor da Baixa cancelada: R$ xxx,xx

DbSelectArea("SE1")
DbSetOrder(1)
DbGoTo(_nRecTit)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KDProxFatº Autor ³ Paulo Lima	     º Data ³  30/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Para o estorno, retorna ao titulo original o      		  º±±
±±º          ³ proximo codigo de Fatura                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KDProxFat(_cPref,_cNum,_cParc,_cCliLoj,_cFatura)
Local _cProxFat := ""
SE5->(DbSetOrder(7))  // Filial + Prefixo + Numero + Parcela + Tipo + CliFor + Loja
SE5->(DbGoTop())
If SE5->(DbSeek(xFilial("SE5") + _cPref + _cNum + _cParc)) 
	Do While !SE5->(Eof()) .and. _cPref == SE5->E5_PREFIXO .and. _cNum == SE5->E5_NUMERO ;
		.And. _cParc == SE5->E5_PARCELA
		
			if AllTrim(SE5->E5_FATURA) <> AllTrim(_cFatura)
		 		if AllTrim(SE5->E5_FATURA) > AllTrim(_cProxFat) 
		    		_cProxFat := AllTrim(SE5->E5_FATURA)            
		 		Endif                                  
		 	Endif

        SE5->(dbSkip())
	Enddo
Endif
Return _cProxFat