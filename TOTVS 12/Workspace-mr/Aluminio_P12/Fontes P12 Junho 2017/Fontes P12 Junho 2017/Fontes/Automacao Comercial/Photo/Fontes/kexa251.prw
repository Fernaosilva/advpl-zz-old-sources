#include "KEXA251.ch"    
#include "rwmake.ch"
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXA251	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 11.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Controle de Producao\Contadores MiniLAB                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA251()  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nOpcoes := 1
Private aOpcoes := {OemToAnsi(STR0001),OemToAnsi(STR0002)}  //"Abertura   ","Fechamento   "
Private oDlg
Private lRedigita := .F.
Private cNumMaq := CriaVar("PB8_NUMMAQ")
Private cNomMaq := CriaVar("PB8_NOMMAQ")
Private nRevIni := 0,nRevFim := 0,nImpIni := 0,nImpFim := 0
Private nDifRev := 0,nDifImp := 0
Private dData   := dDataBase
Private cReFech := CriaVar("PB8_REFECH")
Private cReAber := CriaVar("PB8_REABER")
Private oDlg1
Private _lReabre := .F.
Private _lReaFech:= .F.
Private _cKMiniAF := SuperGetMv("MV_KMINIAF",.T.,"N")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Interface                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ          
@ 97,79  To 294,593 Dialog oDlg Title OemToAnsi(STR0003)  //"Controle de Producao"
@ 12,11  To 89,243  Title OemToAnsi(STR0004)  //"Controle Diario dos Contadores"
@ 27,35  Say OemToAnsi(STR0005) Size 182,12   //"Informar os Contadores de Abertura e Fechamento das Maquinas"
@ 40,34  Radio aOpcoes Var nOpcoes

@ 64,171 BmpButton Type 1 Action (oDlg:End(),K251Dados())
@ 64,201 BmpButton Type 2 Action (oDlg:End() )

Activate Dialog oDlg

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ K251Dados³ Autor ³ Ronaldo Ricardo       ³ Data ³ 11.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Tela de Abertura e Fechamento						              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function K251Dados()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Interface                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 110,90 To 380,639 Dialog oDlg1 Title OemToAnsi(STR0006)  //"Dados de Abertura/Fechamento"
@ 17,8   To  44,263 Title OemToAnsi(STR0007)  //"Dados da Maquina"
@ 25,16  Say OemToAnsi(STR0008)    Size 36,12  //"Num. Maq."
@ 26,62  Get cNumMaq Picture "@!" F3 "K25" Valid(ExistMaq().And. AbreFecha(nOpcoes)) Size  35,10
@ 27,137 Say OemToAnsi(STR0009) Size 39,8  //"Nome Maquina"
@ 27,181 Get cNomMaq Picture "@!"          When .F.              Size 76,10

If nOpcoes = 1  //Abertura
	@ 48,8  To 110,263 Title OemToAnsi(STR0010)  //"Abertura"
	@ 60,16  Say OemToAnsi(STR0011) Size 16,8  //"Data"
	@ 59,62  Get dData When .F. Size 46,10
	@ 60,137 Say OemToAnsi(STR0012) Size 57,8  //"Responsavel"
	@ 59,181 Get cReAber Picture "@!" When .F. Size 73,10
	@ 79,16  Say OemToAnsi(STR0013) Size 45,8  //"Revelacao Inicial"
	@ 78,62  Get nRevIni Picture "@E 999999" Valid nRevIni >= 0 Size 46,10 Object oGetRev
	If lRedigita
		SetFocus(oGetRev:hWnd)
	EndIf
	@ 79,137 Say OemToAnsi(STR0014) Size 43,8  //"Impressao Inicial"
	@ 78,181 Get nImpIni Picture "@E 999999" Valid nImpIni >= 0 Size 53,10
Else				//Fechamento
	@ 48,8   To 110,263 Title OemToAnsi(STR0015)  //"Fechamento"
	@ 60,16  Say OemToAnsi(STR0011) Size 16,8   //"Data"
	@ 59,62  Get dData When .F. Size 46,10
	@ 60,137 Say OemToAnsi(STR0016) Size 57,8  //"Responsavel"
	@ 59,181 Get cReFech Picture "@!" When .F. Size 73,10
	@ 79,16  Say OemToAnsi(STR0017)  Size 45,8  //"Revelacao Final"
	@ 78,62  Get nRevFim Picture "@E 999999"  Valid nRevFim >= 0 Size 46,10
	@ 79,137 Say OemToAnsi(STR0018)  Size 43,8  //"Impressao Final"
	@ 78,181 Get nImpFim Picture "@E 999999"  Valid nImpFim >= 0  Size 53,10
EndIf

@ 120,200 BmpButton Type 1 Action K251Grava(nOpcoes)
@ 120,230 BmpButton Type 2 Action (oDlg1:End() )

Activate Dialog oDlg1

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³K251Grava | Autor ³ Ronaldo Ricardo       | Data ³ 11/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava dados do controle de producao						        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak	 										           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Function K251Grava(nOpGrav)

//Local nOpGrav
Local lExisAber := .F.
Local dDiaAnt   := dData - 1
Local nRIni     := 0
Local nIIni 	 := 0
Local nDifImp   := 0       //Diferenca de impressao entre abertura e fechamento de minilab
Local nDifRev   := 0       //Diferenca de revelacao entre abertura e fechamento de minilab
Local nTamRev   := 0       //Tamanho do campo de diferenca de revelacao
Local nTamImp   := 0       //Tamanho do campo de diferenca de impressao
Local nMaxDifRev:= 0       //Numero maximo de diferenca de revelacoes suportado pelo campo
Local nMaxDifImp:= 0       //Numero maximo de diferenca de impressoes suportado pelo campo
Local cFech     := ""
Local cTexto    := ""

DbSelectArea("PB8")
DbSetOrder(2)
If DbSeek(xFilial("PB8")+cNumMaq+Dtos(dData)) 
   // Se encontrou guarda os dados de Abertura\Fechamento
   nRIni  	 := PB8->PB8_REVINI
   nIIni  	 := PB8->PB8_IMPINI
   cFech  	 := AllTrim(PB8->PB8_REFECH)
   lExisAber := .T.
EndIf   

If nOpGrav = 1   // Abertura
	//Se existir abertura e for possivel reabrir
	If lExisAber .And. _lReabre	
   	   DbSelectArea("PB8")
   	   RecLock("PB8",.F.)
   	   //Dados da abertura
	   PB8->PB8_REVINI := nRevIni
	   PB8->PB8_IMPINI := nImpIni
	   PB8->PB8_REABER := cReAber
	   //Zera dados do fechamento   	
       PB8->PB8_REVFIM := 0
       PB8->PB8_IMPFIM := 0
       PB8->PB8_REFECH := ""
       PB8->PB8_DIFREV := 0
       PB8->PB8_DIFIMP := 0
	   MsUnlock()   
	   If Alltrim(FunName()) == "KEXA251"      		  	  	
		   MsgAlert(OemToANsi(STR0034)+cNumMaq+OemToAnsi(STR0024),OemToAnsi(STR0022))
	   			//"Reabertura da Maquina "   " efetuada!","Atencao!"
			oDlg1:End()
	   EndIf
	   Return	  	
	EndIf

	If Alltrim(FunName()) == "KEXA251"      		  		   	   
	
	   DbSelectArea("PB8")
	   DbGotop()
	   DbSetOrder(2)
	   IF LASTREC() <> 0
		
		   //Verifica fechamento do dia anterior
		   DbSeek(xFilial("PB8")+cNumMaq+Dtos(dDiaAnt),.T.) 
		   If !Found()
		      DbSkip(-1)
		      dDiaAnt := PB8->PB8_DATA
		   EndIf   
	   
		   //Se encontrou fechamento do dia anterior verifica diferenca
		   nFecRev := PB8->PB8_REVFIM
		   nFecImp := PB8->PB8_IMPFIM

		   If ( nFecRev <> nRevIni .Or. nFecImp <> nImpIni ) .And. cNumMaq == PB8->PB8_NUMMAQ .and. !lRedigita
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso tenha encontrado deiferenca entre fechamento/abertura,³
				//³pergunta se deseja redigitar os dados. Caso positivo,      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cTexto := OemToAnsi(STR0025)+DtoC(dDiaAnt)+" "+OemToAnsi(STR0026)+DtoC(dData)+CHR(13)+OemToAnsi(STR0033)
				lRedigita := MsgYesNo(cTexto,OemToAnsi(STR0023))
				//"Houve diferenca entre fechamento do dia "   "com a abertura do dia ","Deseja redigitar?","Abertura da Maquina"
				If lRedigita
					oDlg1:End()
					K251Dados()
					Return
				EndIf
		   EndIf   
   	   ENDIF
    EndIf
   
    RecLock("PB8",.T.)
    PB8->PB8_FILIAL := 	xFilial("PB8")
    PB8->PB8_NUMMAQ := cNumMaq
    PB8->PB8_NOMMAQ := cNomMaq
    PB8->PB8_REVINI := nRevIni
    PB8->PB8_IMPINI := nImpIni
    PB8->PB8_REABER := cReAber
    PB8->PB8_DATA   := dData
    MsUnlock()
	If Alltrim(FunName()) == "KEXA251"   
	   MsgAlert(OemToANsi(STR0023)+cNumMaq+OemToAnsi(STR0024),OemToAnsi(STR0022))
	   			//"Abertura da Maquina "   " efetuada!","Atencao!"
	EndIf	
Else   //Fechamento

	//Se nao houve fechamento
   If Empty(cFech) 
      If cNumMaq = PB8->PB8_NUMMAQ
	     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		 //³Verifica se a diferenca de revelacao e impressao entre abertura e fechamento de minilab ³
		 //³eh compativel com o tamanho do campo do PB8                                             ³
		 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         nDifRev  := nRevFim - nRIni
         nDifImp  := nImpFim - nIIni
         nTamRev  := TamSX3("PB8_DIFREV")[1]
         nTamImp  := TamSX3("PB8_DIFIMP")[1]         
         nMaxDifRev  := Val(Replicate("9",nTamRev))
         nMaxDifImp  := Val(Replicate("9",nTamImp))         
         If nDifRev > nMaxDifRev
            nDifRev   := nMaxDifRev
         EndIf
         If nDifImp > nMaxDifImp
            nDifImp   := nMaxDifImp
         EndIf         
         RecLock("PB8",.F.)
         PB8->PB8_REVFIM := nRevFim
         PB8->PB8_IMPFIM := nImpFim
         PB8->PB8_REFECH := cReFech
         PB8->PB8_DIFREV := nDifRev
         PB8->PB8_DIFIMP := nDifImp
         MsUnlock() 
			If Alltrim(FunName()) == "KEXA251"         
	         MsgAlert(OemToAnsi(STR0027)+cNumMaq+OemToAnsi(STR0024),OemToAnsi(STR0022))
	         		//"Fechamento da Maquina "  " efetuada!","Atencao!"
	  		EndIf
      Else  //Se nao foi feita a abertura
			If Alltrim(FunName()) == "KEXA251"      
	         MsgAlert(OemToAnsi(STR0028),OemToAnsi(STR0022))
	         		//"Abertura da Maquina nao foi efetuada!"+CHR(13)+"Faca primeiro a abertura","Atencao!"
	  		EndIf
      EndIf   
   Else   //Se a contador da maquina ja foi fechado   
      If _lReaFech	//Se for possivel informar um novo fechamento
         nDifRev  := nRevFim - nRIni
         nDifImp  := nImpFim - nIIni
         nTamRev  := TamSX3("PB8_DIFREV")[1]
         nTamImp  := TamSX3("PB8_DIFIMP")[1]         
         nMaxDifRev  := Val(Replicate("9",nTamRev))
         nMaxDifImp  := Val(Replicate("9",nTamImp))         
         If nDifRev > nMaxDifRev
            nDifRev   := nMaxDifRev
         EndIf
         If nDifImp > nMaxDifImp
            nDifImp   := nMaxDifImp
         EndIf         
         RecLock("PB8",.F.)
         PB8->PB8_REVFIM := nRevFim
         PB8->PB8_IMPFIM := nImpFim
         PB8->PB8_REFECH := cReFech
         PB8->PB8_DIFREV := nDifRev
         PB8->PB8_DIFIMP := nDifImp
         MsUnlock() 
			If Alltrim(FunName()) == "KEXA251"         
	         MsgAlert(OemToAnsi(STR0027)+cNumMaq+OemToAnsi(STR0024),OemToAnsi(STR0022))
	        		//"Fechamento da Maquina "  " efetuada!","Atencao!"
	  		EndIf
      EndIf
   EndIf   
EndIf   

If Alltrim(FunName()) == "KEXA251"      		  
	oDlg1:End()
EndIf

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ExistMaq  | Autor ³ Ronaldo Ricardo       | Data ³ 14/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida maquina e busca descricao da mesma		  		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Function ExistMaq()

Local aArea := GetArea()

dbSelectArea("PB7")
dbSetOrder(1)
If dbSeek(xFilial("PB7")+M->cNumMaq)
   cNomMaq := PB7->PB7_NOMMAQ
   RestArea(aArea)
   Return (.T.)
Else
   MsgAlert(OemToAnsi(STR0030),OemToAnsi(STR0022))
            //"Maquina nao cadastrada!","Atencao!"
   RestArea(aArea)
   Return (.F.)
EndIf         

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³AbreFecha | Autor ³ Ronaldo Ricardo       | Data ³ 06/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se pode reabrir ou informar um novo fechamento		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Function AbreFecha(nOp)

Local cFech     := ""

//Validar se esta aberto ou sera feita a reabertura
DbSelectArea("PB8")
DbSetOrder(2)
If DbSeek(xFilial("PB8")+cNumMaq+Dtos(dData))
	// Se encontrou guarda os dados de Abertura/Fechamento
	nRIni  	 := PB8->PB8_REVINI
	nRevIni   := PB8->PB8_REVINI
	nIIni  	 := PB8->PB8_IMPINI
	nImpIni   := PB8->PB8_IMPINI
	cFech  	 := AllTrim(PB8->PB8_REFECH)
	nRevFim	 := PB8->PB8_REVFIM
	nImpFim	 := PB8->PB8_IMPFIM
	lExisAber := .T.
Else
	If nOp == 2
		MsgAlert(OemToAnsi(STR0042),OemToansi(STR0022))	//"Nao e possivel efetuar o fechamento porque a abertura do Minilab nao foi efetuada!"
		If Alltrim(FunName()) == "KEXA250"
			oDlg1:End()
		EndIf		
		Return(.F.)
	Else
		Return(.T.)
	EndIf
EndIf

If nOp == 1		//Abertura
	// Se ja existir a abertura e nao houver fechamento
	If lExisAber
		If _cKMiniAF # "N"
			If Empty(cFech)
				If !MsgNoYes(OemToAnsi(STR0019)+cNumMaq+OemToAnsi(STR0020)+CHR(13)+;
					OemToAnsi(STR0035),OemToAnsi(STR0022))	//"Deseja efetuar a reabertura ?"
					If Alltrim(FunName()) == "KEXA250"
						oDlg1:End()
					EndIf
					Return(.F.)
				EndIf
			Else
				If !MsgNoYes(OemToAnsi(STR0019)+cNumMaq+OemToAnsi(STR0036)+CHR(13)+;
					OemToAnsi(STR0037)+CHR(13)+;
					OemToAnsi(STR0038)+CHR(13)+;
					OemToAnsi(STR0035),OemToAnsi(STR0022))
					If Alltrim(FunName()) == "KEXA251"					
						oDlg1:End()
					EndIf
					Return(.F.)
				EndIf			
			EndIf		
			If _cKMiniAF == "P"
				If !KSenhaU(STR0039,.F.)	//"Para reabrir o minilab e necessario a senha do Superior ou Administrador!"
					If Alltrim(FunName()) == "KEXA251"				
						oDlg1:End()
					EndIf
					Return(.F.)
				EndIf
			EndIf
			_lReabre := .T.
		Else	//Nao pode informar reabertura
		    If Empty(cFech)
				MsgAlert(OemToAnsi(STR0019)+cNumMaq+OemToAnsi(STR0020)+CHR(13)+OemToAnsi(STR0021),OemToAnsi(STR0022))
				// "Contador da Maquina "  " ja esta aberto!"  "So pode ser efetuado o fechamento!","Atencao!"
			Else
				MsgAlert(OemToAnsi(STR0019)+cNumMaq+OemToAnsi(STR0036)+CHR(13)+OemToAnsi(STR0043),OemToAnsi(STR0022))
				// "Contador da Maquina "  " ja esta fechado!"  "Reabertura nao permitida. Verifique o parametro MV_KMINIAF!","Atencao!"			
			Endif
				
			If Alltrim(FunName()) == "KEXA251"			
				oDlg1:End()
			EndIf
			Return(.F.)
		EndIf
	EndIf
Else		//Fechamento
	If Empty(cFech)	//Nao houve fechamento
		Return(.T.)
	Else		//Ja existe um fechamento
		If _cKMiniAF # "N"
			If !MsgNoYes(OemToAnsi(STR0019)+cNumMaq+OemToAnsi(STR0036)+CHR(13)+;
				OemToAnsi(STR0040),OemToAnsi(STR0022))
				If Alltrim(FunName()) == "KEXA251"				
					oDlg1:End()
				EndIf
				Return(.F.)
			Else
				If _cKMiniAF == "P"
					If !KSenhaU(STR0041,.F.)	//"Para informar um novo fechamento e necessario a senha do Superior ou Administrador!"
						If Alltrim(FunName()) == "KEXA251"					
							oDlg1:End()
						EndIf
						Return(.F.)
					EndIf
				EndIf
				_lReaFech := .T.
			EndIf
		Else	//Nao pode informar novo fechamento
	      MsgAlert(OemToAnsi(STR0029)+PB8->PB8_REFECH,OemToAnsi(STR0022))
      		  //"O fechamento desta Maquina ja foi efetuado pelo ","Atencao!"
			If Alltrim(FunName()) == "KEXA251"      		  
				oDlg1:End()
			EndIf
			Return(.F.)
		EndIf
	EndIf
EndIf

Return(.T.)
