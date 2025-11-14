#include "KEXA020T.ch"    
#include "rwmake.ch"
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXA020T	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 06.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Troca envelope de um cliente que ainda nao foi captado e   ³±±
±±³			 ³ que tenha sido gerado para outro cliente verificando se ja ³±±
±±³			 ³ existe envelope gerado para este novo cliente, caso exista ³±±
±±³			 ³ deve-se alterar o numero do envelope que sera Registrado   ³±±
±±³			 ³ no sistema para este novo cliente.								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico BelColor								                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA020T()  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oDlg1,oEnv
Private _cCliAtu := GetMv("MV_CLIPROV") + Space(6-Len(GetMv("MV_CLIPROV")))
Private _cLojAtu := GetMv("MV_LOJPROV") + Space(2-Len(GetMv("MV_LOJPROV")))
Private _cEnvAtu := Space(10)
Private _cCliNew := Space(6)
Private _cLojNew := Space(2)
Private _cResp   := CriaVar("PB8_REABER")
  
//Para utiliza esta rotina e necessario que os campos PC3_DATTRO, PC3_ENVTRO, PC3_CLITRO, PC3_LOJTRO e PC3_RESTRO
If Len(TamSX3("PC3_DATTRO")) == 0 .Or. Len(TamSX3("PC3_ENVTRO")) == 0 .Or. Len(TamSX3("PC3_CLITRO")) == 0 .Or. ;
	Len(TamSX3("PC3_LOJTRO")) == 0 .Or. Len(TamSX3("PC3_RESTRO")) == 0
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Interface                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 110,90 To 310,639 Dialog oDlg1 Title OemToAnsi(STR0002)  //"Troca cliente provisorio"

@ 17,8   To  44,263 Title OemToAnsi(STR0003)  //"Dados do cliente provisorio"

@ 26,16  Say OemToAnsi(STR0004)    Size 36,12  //"Cliente : "
@ 25,40  Get _cCliAtu Picture "@!" F3 "SA1" 	Valid ValCli(1,_cCliAtu) Size  35,10

@ 26,75  Say OemToAnsi(STR0005) Size 36,12		//"Loja : "
@ 25,90  Get _cLojAtu Picture "@!" Valid ValCli(2,_cCliAtu,_cLojAtu) Size 20,10

@ 25,137 Say OemToAnsi(STR0006) Size 39,8  //"Envelope : "
@ 25,181 Get _cEnvAtu Picture "@E 9999999999" Valid ValEnv() Object oEnv Size 60,10

@ 48,8  To 75,263 Title OemToAnsi(STR0007)  //"Dados do novo cliente"

@ 60,16  Say OemToAnsi(STR0004) Size 16,8  //"Cliente : "
@ 59,40  Get _cCliNew Picture "@!" F3 "SA1" Valid ValCli(1,_cCliNew) Size 35,10

@ 60,75  Say OemToAnsi(STR0005) Size 16,8  //"Loja : "
@ 59,90  Get _cLojNew Picture "@!" Valid ValCli(2,_cCliNew,_cLojNew) Size 20,10	

@ 60,137 Say OemToAnsi(STR0008) Size 57,8  //"Responsavel : "
@ 59,181 Get _cResp Picture "@!" When .F. Size 73,10

@ 80,200 BmpButton Type 1 Action K020Grava()
@ 80,230 BmpButton Type 2 Action (oDlg1:End() )

Activate Dialog oDlg1 centered

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³K020Grava | Autor ³ Ronaldo Ricardo       | Data ³ 06.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava troca do envelope provisorio								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak	 										           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Static Function K020Grava()

Local cVend := GetMv("MV_VENDPAD") + Space(6-Len(GetMv("MV_VENDPAD")))
Local cTel  := "0"

Private _cEnvNew := _cEnvAtu
Private cFecha := .F.

//Valida a tela inteira
If !ValTela()
	Return(.F.)
EndIf

//Verifica se o envelope ja existe para o cliente novo ou se o mesmo 
//ja esta sendo utilizado para o cliente atual
While !NewEnv()
	DigEnv()
	If cFecha
		oDlg1:End()
		Return
	EndIf
End

//Confirma gravacao
If !MsgYesNo(STR0010+_cCliAtu+"/"+_cLojAtu+CHR(13)+;
				 STR0011+_cCliNew+"/"+_cLojNew,STR0001)
				 //"Confirma troca do envelope "+_cEnvAtu+" do cliente "
				 //"para o envelope "+_cEnvNew+" do cliente "  ### "Atencao!"
	Return(.F.)
EndIf

//Grava no PC3 que o envelope foi trocado
DbSelectArea("PC3")
DbSetOrder(1)
DbSeek(xFilial("PC3")+_cEnvAtu+_cCliAtu+_cLojAtu)
RecLock("PC3",.F.)
Replace PC3_DATTRO 	With dDataBase
Replace PC3_ENVTRO 	With _cEnvNew
Replace PC3_CLITRO 	With _cCliNew
Replace PC3_LOJTRO 	With _cLojNew
Replace PC3_RESTRO 	With _cResp
MsUnlock()

//Posiciona no cadastro de clientes
DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1")+_cCliNew+_cLojNew)

//Grava cabecalho do envelope
DbSelectArea("PA1")
Reclock("PA1",.T.)
Replace PA1_FILIAL    With xFilial("PA1")
Replace PA1_ENVELO    With _cEnvNew
Replace PA1_DTAINC    With dDataBase
Replace PA1_DTAPRE    With dDataBase
Replace PA1_RESPON    With _cResp
Replace PA1_VEND      With cVend
Replace PA1_CODCLI    With _cCliNew
Replace PA1_LOJA      With _cLojNew
Replace PA1_NOMCLI    With SA1->A1_NOME
Replace PA1_TELCLI    With IIF(!Empty(Alltrim(SA1->A1_TEL)),SA1->A1_TEL,cTel)
Replace PA1_FLGSTA    With "R"
Replace PA1_FLGACU    With .F.
MsUnlock()

//Grava historico do envelope
/*
dbSelectArea("PA5")
RecLock("PA5",.T.)
Replace PA5_FILIAL  With xFilial("PA5")
Replace PA5_DATA    With dDataBase
Replace PA5_ENVELO  With PA1->PA1_ENVELO
Replace PA5_CLIENT  With PA1->PA1_CODCLI
Replace PA5_LOJA    With PA1->PA1_LOJA
Replace PA5_STATUS  With PA1->PA1_FLGSTA
Replace PA5_RESPON  With PA1->PA1_RESPON
MsUnlock()
*/
GravaPA5(dDataBase,PA1->PA1_ENVELO,PA1->PA1_FLGSTA,PA1->PA1_RESPON,PA1->PA1_CODCLI,PA1->PA1_LOJA,xFilial("PA5"),Time())	

oDlg1:End()

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³NewEnv    | Autor ³ Ronaldo Ricardo       | Data ³ 06.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o envelope ja esta sendo utilizado para o      ³±±
±±³			 ³ cliente novo.															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Static Function NewEnv()

//Verifica se esta sendo utilizado
DbSelectArea("PA1")
DbSetOrder(1)
If DbSeek(xFilial("PA1")+_cEnvNew+_cCliNew+_cLojNew)
	MsgAlert(STR0012+_cCliNew+"/"+_cLojNew+CHR(13)+STR0013,STR0001)
				//"O Envelope "+_cEnvNew+" ja esta sendo usado pelo cliente "
				//"Altere o numero do envelope."  ###  "Atencao!"
	Return(.F.)
EndIf

//Verifica se o envelope foi gerado
DbSelectArea("PC3")
DbSetOrder(1)
If DbSeek(xFilial("PC3")+_cEnvNew+_cCliNew+_cLojNew)
	MsgAlert(STR0014+_cCliNew+"/"+_cLojNew+CHR(13)+STR0013,STR0001)
				//"O Envelope "+_cEnvNew+" ja foi gerado para o cliente "
				//"Altere o numero do envelope."  ###  "Atencao!"
	Return(.F.)
EndIf

Return(.T.)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³DigEnv    | Autor ³ Ronaldo Ricardo       | Data ³ 06.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Tela para digitacao do novo numero do envelope se o atual  ³±±
±±³Descri‡ao ³ ja existir para o cliente novo.									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Static Function DigEnv()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oDlgNew
Local lRet := .F.

_cEnvNew := Space(10)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Interface                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 263,229 To 367,566 Dialog oDlgNew Title OemToAnsi(STR0009)		//"Numero do Envelope"

@ 15,26 Say OemToAnsi(STR0006) Size 24,8		//"Envelope : "
@ 14,55 Get _cEnvNew Picture "@E 9999999999" Valid Env() Size 60,10

@ 34,70  BmpButton Type 1 Action (lRet:= .T.,Close(oDlgNew))
@ 34,100 BmpButton Type 2 Action (lRet:= .F.,Close(oDlgNew))

Activate Dialog oDlgNew Centered

_cEnvNew := StrZero(Val(_cEnvNew),10)

//Se o envelope novo estiver zerado ou em branco retorno 
//para o valor atual
If Val(_cEnvNew) == 0 .Or. Empty(Alltrim(_cEnvNew))
	_cEnvNew := _cEnvAtu
EndIf

//Verifica se o usuario deseja sair da rotina porque fica em loop
//ate que seja digitado um numero valido de envelope
If !lRet
	If MsgYesNo(STR0015)		//"Deseja sair da rotina ? "
		cFecha := .T.
	Else
		Return(.F.)
	EndIf	
EndIf

Return(lRet)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ValCli    | Autor ³ Ronaldo Ricardo       | Data ³ 06.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida o codigo e a loja do cliente atual e do novo		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Static Function ValCli(nTipo,cCli,cLoj)

Local lRet := .F.

//Se for so a validacao do codigo do cliente
If nTipo == 1
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial("SA1")+cCli)
		lRet := .T.
	EndIf
Else    //Se for a validacao do codigo e loja do cliente
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial("SA1")+cCli+cLoj)
		lRet := .T.
	EndIf	
EndIf

//Mensagem que o cliente nao existe
If !lRet
	MsgAlert(STR0016,STR0001)		//"Cliente nao existe!"  ###  "Atencao!"
EndIf 

Return(lRet)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ValEnv    | Autor ³ Ronaldo Ricardo       | Data ³ 06.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida se o envelope atual pode ser trocado.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Static Function ValEnv()

Local lRet := .T.

_cEnvAtu := StrZero(Val(_cEnvAtu),10)

//Verifica se o envelope atual ja esta sendo utilizado
DbSelectArea("PA1")
DbSetOrder(1)
If DbSeek(xFilial("PA1")+_cEnvAtu+_cCliAtu+_cLojAtu) 
	If PA1->PA1_FLGSTA # "C"
		MsgAlert(STR0017+CHR(13)+STR0018+CHR(13)+STR0019,STR0001)
					//"Este envelope ja esta sendo utilizado!"
					//"Esta rotina so permite troca de envelopes que"
					//"foram gerados mas nao estao sendo utilizados." ### "Atencao!"
		Return(.F.)
	Else
		If MsgYesNo(STR0026)		//"Este envelope foi cancelado. Deseja realmente troca-lo ?"
		
			DbSelectArea("PA2")
			DbSetOrder(1)
			DbSeek(xFilial("PA2")+_cEnvAtu+_cCliAtu+_cLojAtu) 
			While !PA2->(Eof()) .And. PA2->PA2_ENVELO == _cEnvAtu .And. ;
				PA2->PA2_CLIENT == _cCliAtu .And. PA2->PA2_LOJA == _cLojAtu
					RecLock("PA2",.F.)
					DbDelete()
					MsUnlock()					
				PA2->(DbSkip())
			End
			
			DbSelectArea("PA1")
			RecLock("PA1",.F.)
			DbDelete()
			MsUnlock()
		Else
			Return(.F.)
		EndIf
	EndIf
EndIf

//O envelope atual deve ter sido gerado para que possa ser trocado
DbSelectArea("PC3")
DbSetOrder(1)
If !DbSeek(xFilial("PC3")+_cEnvAtu+_cCliAtu+_cLojAtu)
	MsgAlert(STR0020+CHR(13)+STR0021+CHR(13)+STR0022,STR0001)
				//"Este envelope nao foi gerado para este cliente!"
				//"Esta rotina so permite troca de envelopes que"
				//"foram gerados para o cliente." ### "Atencao!"
	Return(.F.)
ElseIf !Empty(PC3_DATTRO)		//Verifica se o envelope atual ja foi trocado
	MsgAlert(STR0023+PC3_CLITRO+"/"+PC3_LOJTRO,STR0001)	
				//"O Envelope "+_cEnvAtu+" ja foi trocado para o cliente " ### "Atencao!"
	Return(.F.)
EndIf

Return(lRet)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Env		   | Autor ³ Ronaldo Ricardo       | Data ³ 06.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o numero do envelope novo e valido.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Static Function Env()

Local lRet := .T.

_cEnvNew := StrZero(Val(_cEnvNew),10)

//Verifica se o numero do envelope e zero
If Val(_cEnvNew) == 0
	lRet := .F.
ElseIf Empty(Alltrim(_cEnvNew))		//Verifica se o numero do envelope esta em branco
	lRet := .F.	
EndIf

//Mensagem que o numero do envelope nao e valido
If !lRet
	MsgAlert(STR0024,STR0001)	//"O numero do envelope nao pode ser Zero e nao pode estar vazio!" ### "Atencao!"
EndIf

Return(lRet)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Valtela   | Autor ³ Ronaldo Ricardo       | Data ³ 06.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao da tela de troca do provisorio.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Static Function Valtela()

//Verifica se existem campos em branco
If Empty(_cCliAtu) .Or. Empty(_cLojAtu) .Or. Empty(_cEnvAtu) .Or.;
	Empty(_cCliNew) .Or. Empty(_cLojNew) 
	MsgAlert(STR0025,STR0001)	//"Existem campos obrigatorios em branco!" ### "Atencao!"
	Return(.F.)
EndIf

//Verifica numero do envelope atual
If !Env()
	Return(.F.)
EndIf

//Verifica se o envelope atual pode ser trocado
If !ValEnv()		
	Return(.F.)
EndIf

//Verifica os dados do cliente e loja atual
If !ValCli(2,_cCliAtu,_cLojAtu)
	Return(.F.)	
EndIf

//Verifica os dados do novo cliente e loja 
If !ValCli(2,_cCliAtu,_cLojAtu)
	Return(.F.)
EndIf

Return(.T.)