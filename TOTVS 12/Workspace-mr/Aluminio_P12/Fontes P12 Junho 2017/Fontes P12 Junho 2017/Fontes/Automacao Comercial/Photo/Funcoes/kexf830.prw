#INCLUDE "PROTHEUS.CH"  
#INCLUDE "KEXF830.CH"  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXF830  ºAutor  ³Fernando Machima    º Data ³  26/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada chamado da TudoOK do cad. de Clientes.     º±±
±±º		     ³Valida gravacao do Registro Fiscal                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS -El Salvador                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Danilo Calil³20/09/05³093258³Criado o Ponto de Entrada "M030TOKFIM"    ³±±
±±³            ³        ³      ³para o cliente Oticas Maria Jose          ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function KEXF830(nOpc)

Local _lRet       := .T.							//Variavel de Retorno      
Local _lFound     := .F.							//Verifica se e final de arquivo no SA1
Local _cCodClie	  := Space(TamSX3("A1_COD")[1])	//Codigo do Cliente
Local _cLojClie	  := Space(TamSX3("A1_LOJA")[1])	//Loja do Cliente
Local _aArea      := GetArea()  					//GetArea
Local lM030TOkFim := ExistBlock("M030TOKFIM") 		//Armazena Ponto de Entrada
Local xRet											//Verifica se eh logico ou numero  a varial _lRet

DEFAULT nOpc 	:= 3
										

If cPaisLoc == "SAL"
	DbSelectArea("SA1")
	DbSetOrder(3)
	If !Empty(M->A1_CGC) .AND. MsSeek(xFilial("SA1")+M->A1_CGC)
		While !Eof() .AND. xFilial("SA1")+M->A1_CGC == SA1->A1_FILIAL+SA1->A1_CGC .AND.;
			!_lFound
			//Desconsiderar se for o proprio cliente
			If M->A1_COD == SA1->A1_COD
				DbSkip()
				Loop
			EndIf
			_lFound    := .T.
			_lRet      := .F.
			_cCodClie  := SA1->A1_COD
			_cLojClie  := SA1->A1_LOJA			
		End
	EndIf

    If !_lRet
	   MsgStop(STR0001+_cCodClie+"/"+_cLojClie)	  //"Registro Fiscal ja gravado para o cliente "
	Else
	    //Para Contribuinte forcar a digitacao do RF
		If M->A1_TIPO == "1"  //Contribuinte
		   If Empty(M->A1_CGC)                                                                    
		      _lRet  := .F.		   
		      MsgStop(STR0002)  //"Para Cliente Contribuinte, digitar o Registro Fiscal."		   
		   EndIf
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada para Ponto de Entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lM030TOkFim .AND. _lRet
   xRet :=	Execblock("M030TOKFIM",.F.,.F.,{nOpc})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o _xRet eh logico, sendo sim e existindo o³
	//³Ponto M030TOKFIM, o _lRet retorna .T.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ValType(xRet) == "L"
      _lRet  := xRet
   EndIf
EndIf

RestArea(_aArea)

Return (_lRet)