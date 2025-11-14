#INCLUDE "Rwmake.ch"
#INCLUDE "KEXA600.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA600  บ Autor ณ Ronaldo Ricardo    บ Data ณ  08/11/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Captacao de Envelopes por Codigo de Barra				  บฑฑ
ฑฑบ          ณ 															  บฑฑ
ฑฑบAlteracao ณ Kelly Christine Lopes									  บฑฑ
ฑฑบ02/08/01  ณ Grava como Codigo de Vendedor no Envelope o Vendedor logadoบฑฑ
ฑฑบ          ณ no KRMS, conforme relacionamento entre Vendedor x Usuario  บฑฑ
ฑฑบ          ณ no Cadastro de Vendedores.								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA600()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private cCodCli := Space(6)
Private cLoja   := Space(2)
Private cNomCli := Space(40)
Private cTelCli := Space(15)
Private cEnvelo := Space(10)
Private cEnvCli := Space(18)
Private cChave  := Space(18)
Private oLeEnv,oAltEnv
Private cEnv 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Tela de digitacao do Cliente+Loja+Envelope								   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
@ 141,190 To 283,611 Dialog oLeEnv Title OemToAnsi(STR0001)

@ 29,42 Say OemToAnsi(STR0002) Size 31,8
@ 29,84 Get cEnvCli Size 76,10 Valid NaoVazio() .And. _fProssegue()
@ 54,165 BmpButton Type 1 Action Close(oLeEnv)

Activate Dialog oLeEnv                          

Return
                             
//
// FUNCAO PARA PROCESSAMENTO
//
Static Function _fProssegue()

cCodCli := Space(6)
cLoja   := Space(2)
cNomCli := Space(40)
cTelCli := Space(15)
cEnvelo := Space(10)

DbSelectArea("PC3")
DbSetOrder(1)
If DbSeek(xFilial("PC3")+cEnvCli)

	cCodCli := PC3->PC3_CODCLI
	cLoja   := PC3->PC3_LOJA
	cEnvelo := PC3->PC3_ENVELO
	
   DbSelectArea("PA1")   //Verifica se o envelope ja foi captado
   DbSetOrder(1)
   If DbSeek(xFilial("PA1")+cEnvCli)
      MsgBox(OemToAnsi(STR0003)+SubStr(cEnvCli,1,10)+OemToAnsi(STR0004)+CHR(13)+;
      		 OemToAnsi(STR0005),OemToAnsi(STR0006))
      Return		 
   EndIf
   
	DbSelectArea("SA1")  //Posiciona no Nome e Telefone do Cliente
	DbSetOrder(1)
	If DbSeek(xFilial("SA1")+cCodCli+cLoja)
		cNomCli := SA1->A1_NOME
		cTelCli := IIf(Empty(SA1->A1_TEL),"0"+Space(14),SA1->A1_TEL)
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Tela para alteracao do Nome e Telefone do Cliente						   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	@ 117,97 To 259,664 Dialog oAltEnv Title OemToAnsi(STR0007)

	@ 9,14   Say OemToAnsi(STR0008)  Size 22,8
	@ 9,108  Say OemToAnsi(STR0009)     Size 15,8
	@ 27,15  Say OemToAnsi(STR0010)     Size 19,8
	@ 28,184 Say OemToAnsi(STR0011) Size 26,8
	@ 10,184 Say OemToAnsi(STR0012) Size 27,8

	@ 8,42   Get cCodCli Size 43,10 When .F.
	@ 8,131  Get cLoja   Size 20,10 When .F.
	@ 8,221  Get cEnvelo Size 55,10 When .F.
	@ 28,41  Get cNomCli Size 135,10
	@ 28,220 Get cTelCli Size 56,10


	@ 55,198  BmpButton Type 1 Action GravaEnv()
	@ 55,228  BmpButton Type 2 Action Close(oAltEnv)
	
	Activate Dialog oAltEnv
   
Else
	MsgBox(OemToAnsi(STR0013)+SubStr(cEnvCli,01,10) + OemToAnsi(STR0014) +SubStr(cEnvCli,11,06) + OemToAnsi(STR0015) + SubStr(cEnvCli,17,02),OemToAnsi(STR0006))
EndIf

cEnvCli := Space(18)

Return

//------------------------------------------------------
// ALIMENTAR ARQUIVO PA1 , PA5 -> CAPTACAO DE ENVELOPES
//-------------------------------------------------------------
Static Function GravaEnv()

Local cUserLog	:=	ALLTRIM(__cUserId)	//	Codigo do Usuario logado no KRMS
Local cCodVend	:=	""

dbSelectArea("SA3")		//	Cadastro de Vendedores
dbSetOrder(7)
If	dbSeek(xFilial("SA3")+cUserLog)	//	O Usuario e' um Vendedor
	cCodVend	:=	SA3->A3_COD		//	Codigo do Vendedor
Else
	cCodVend	:=	ALLTRIM(GetMv("MV_VENDPAD"))	//	Vendedor Padrao
Endif

If RecLock("PA1",.T.)
   PA1->PA1_FILIAL := xFilial("PA1")
   PA1->PA1_ENVELO := cEnvelo 
   PA1->PA1_RESPON := Subs(cUsuario,7,13)
   PA1->PA1_DTAINC := dDataBase
   PA1->PA1_DTAPRE := dDataBase
   PA1->PA1_CODCLI := cCodCli
   PA1->PA1_LOJA   := cLoja
   PA1->PA1_NOMCLI := cNomCli
   PA1->PA1_TELCLI := cTelCli
   PA1->PA1_FLGSTA := "R"
   PA1->PA1_SINAL  := 0
   PA1->PA1_FLGACU := .F.
   PA1->PA1_VEND   := cCodVend
   MsUnlock()
Endif

//GrvAudito(dDataBase,PA1->PA1_ENVELO,PA1->PA1_FLGSTA,PA1->PA1_RESPON,PA1->PA1_CODCLI,PA1->PA1_LOJA,PA1->PA1_FILIAL)
GravaPA5(dDataBase,PA1->PA1_ENVELO,PA1->PA1_FLGSTA,PA1->PA1_RESPON,PA1->PA1_CODCLI,PA1->PA1_LOJA,PA1->PA1_FILIAL,Time())

Close(oAltEnv)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GrvAuditoบ Autor ณ Ronaldo Ricardo    บ Data ณ  01/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava alteracao da Situacao do Envelope no arquivo do 	  บฑฑ
ฑฑบ          ณ Historico do Envelope (PA5).                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function GrvAudito(dDatAd,cEnvAd,cStAd,cRespAd,cCliAd,cLojAd,cFilAd)

//Local dDatAd,cEnvAd,cStAd,cRespAd,cCliAd,cLojAd,cFilAd
Local aArea := GetArea()
 
dbSelectArea("PA5")
If RecLock("PA5",.T.)
   Replace PA5_FILIAL  With  cFilAd
   Replace PA5_DATA    With  dDatAd
   Replace PA5_ENVELO  With  cEnvAd
   Replace PA5_STATUS  With  cStAd
   Replace PA5_RESPON  With  cRespAd
   Replace PA5_CLIENT  With  cCliAd
   Replace PA5_LOJA    With  cLojAd
   MsUnlock()
Endif   
RestArea(aArea)

Return