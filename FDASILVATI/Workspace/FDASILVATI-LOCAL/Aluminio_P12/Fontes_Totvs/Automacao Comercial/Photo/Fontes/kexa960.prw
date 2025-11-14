#INCLUDE "Rwmake.ch"
#include "kexa960.ch"    
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ kexa960	³ Autor ³ Almeida               ³ Data ³ 08.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Rotina para alteracao de Pontos de Fidelidade do Cliente   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak - Retes                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function kexa960()  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private _cCodCli   := SA1->(CriaVar("A1_COD",.F.)) 
Private _cLoja     := SA1->(CriaVar("A1_LOJA",.F.))
Private _cMotivo   := PE4->(CriaVar("PE4_MOTIVO"))
Private _cCombo    := STR0001               //  #DEFINE STR0001 "Adicionar"
Private _aCombo    := {STR0001,STR0002}	   //  #DEFINE STR0002 "Diminuir"
Private _lLibera   :=.F.
Private _nPontos   := 0
Private _cFilial   := ""
Private _cNome     := ""
Private _nPontos   := ""
Private _nPontSald := 0
Private _nPontAtual:= 0
Private oMotivo,oFilial,oCliente,oNome,oLoja,oCombo,oDlg,oPontSald,oPontAtual


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Interface                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ          

//	#DEFINE STR0003 "Controle de Pontos de Clientes - Fidelidade"
//	#DEFINE STR0004 "Informe o cliente desejado"
@ 97,79  To 294+80+40,593 Dialog oDlg Title OemToAnsi(STR0003)
@ 12,11  To 105+20,243  Title OemToAnsi(STR0004)

@ 028+2,35 SAY STR0005 //	#DEFINE STR0005 "Cliente-Loja:"
@ 028+2,110 SAY "-"
@ 048+2,35 SAY STR0006 // 	#DEFINE STR0006 "Pontos Atuais:"
@ 068+2,35 SAY STR0007 // 	#DEFINE STR0007 "Alteracao:"
@ 088+2,35 SAY STR0008 // 	#DEFINE STR0008 "Quantidade:"
@ 108+2,35 SAY STR0009 // 	#DEFINE STR0009 "Motivo:"


@ 028,078  Get _cCodCli      Picture "@!"  Size 30,10   F3 "SA1" When .T. Valid ValClie() Object oCliente
@ 028,117  Get _cLoja        Picture "@!"  Size 15,10   when .T.  Valid ValLoj() Object oLoja
@ 028,137  Get _cNome        Picture "@!"  Size 100,10  When .F. Object oNome

@ 048,078  Get _nPontSald    Picture "@E 9,999,999.99"  Size 100,10  When .F. Object oPontSald
@ 068,078  ComboBox _cCombo   Items _aCombo   Size 100,21  Object oCombo
@ 088,078  Get _nPontAtual   Picture "@E 9,999,999.99"  Size 100,21  Object oPontAtual
@ 108,078  Get _cMotivo      Picture "@S50"  Size 100,21  Object oMotivo
                      
@ 135,176 BmpButton Type 1 Action (K915Dados())
@ 135,206 BmpButton Type 2 Action (oDlg:End() )

Activate Dialog oDlg CENTERED

Return

/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ K915Dados³ Autor ³ Almeida               ³ Data ³ 27.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Grava Pontos de Fidelidade Alterado       	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function K915Dados()
Local _nPontos

   
DbSelectArea("SA1")
DbsetOrder(1)
if !(Dbseek(xFilial("SA1")+_cCodCli+_cLoja)) // Filial + Cliente + Loja
	// #DEFINE STR0010 "Cliente nao Encontrado...Favor verificar os dados informados..."
   MsgInfo(STR0010)
   return(.f.)
Endif    

If !(SA1->A1_PARTIFI == "1")
	//#DEFINE STR0011 "Cliente nao participa da fidelidade..."
   MsgInfo(STR0011)
   return(.f.)
Endif

If _nPontAtual = 0
	//#DEFINE STR0012 "Favor Informar o numero de Pontos desejados para este Cliente..."
   MsgInfo(STR0012)
   return(.f.)
Endif

If _nPontAtual < 0
	//#DEFINE STR0013 "Os pontos do cliente nao podem ficar negativos...Verifique o numero informado!"
   MsgInfo(STR0013)
   return(.f.)
Endif


//  #DEFINE STR0001 "Adicionar"
if alltrim(_cCombo) == STR0001  
	_nPontos := _nPontSald + _nPontAtual
Else
   _nPontos := _nPontSald - _nPontAtual  
Endif


if _nPontos < 0
	//#DEFINE STR0013 "Os pontos do cliente nao podem ficar negativos...Verifique o numero informado!"
   MsgInfo(STR0013)
   Return(.f.)
Endif    

If !_lLibera       // Nao deixa ficar pedido a senha todas as vezes.
	//#DEFINE STR0014 "Para alterar o total de pontos do cliente a senha dever ser do Superior ou do Administrador"
   IF !KSENHAU(STR0014,.F.)
      RETURN(.f.) 
   Else 
 	   _lLibera:=.T.
 	Endif  
Endif      

//	#DEFINE STR0015 "Confirma a Alteracao dos Pontos"
If !(MsgYesNo(STR0015))
   return(.f.)
Endif   


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 	
//³Atualiza numero de Pontos do Cliente       ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA1")
RecLock("SA1",.F.)
SA1->A1_PTATUFI := _nPontos
MsUnlock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 	
//³Grava Historico da Fidelidade              ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("PE4")
RecLock("PE4",.T.)
PE4_FILIAL := xFilial("PE4")
PE4_COD    := SA1->A1_COD
PE4_LOJA   := SA1->A1_LOJA
PE4_DATA   := dDataBase 
PE4_RESPON := Subs(ALLTRIM(cUsuario),7,13)
PE4_SLDANT := _nPontSald
PE4_PONTOS := _nPontAtual
PE4_TIPO   := IIF( _nPontos > _nPontSald , "A" , "D" )
PE4_ORIGEM := "KEXA960"
PE4_MSFIL  := SM0->M0_CODFIL
PE4_MOTIVO := _cMotivo
PE4_HORA   := SubStr(Time(),1,TamSX3("PE4_HORA")[1])
MsUnlock()

_nPontSald:= SA1->A1_PTATUFI
_nPontAtual:= 0
_cMotivo   := PE4->(CriaVar("PE4_MOTIVO"))

oPontSald:Refresh()
oPontAtual:Refresh()
oMotivo:Refresh()

Return(.t.) 


/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ ValClie()³ Autor ³ Almeida               ³ Data ³ 27.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida Cliente                            	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ValClie()

/*  RETIRADA PORQUE NO PADRAO E UTILIZADAO TAMBEM O OBJETO OGET
Local cCliAnt   	   := GetMv( "MV_CLIPAD" )
Local cLojAnt	      := GetMv( "MV_LOJAPAD" )
Private cConfCli		:= GetMv("MV_CONFCLI")
Private lVendaRapida := .f.

If lj010Clien(@_cCodCli,@_cLoja,@cCliAnt,@cLojAnt,oDlg,GetMv("MV_CREDCLI"),oDlg) 
   _cNome     := SA1->A1_NOME
   _nPontSald := SA1->A1_PTATUFI
	oNome:Refresh()
	oPontSald:Refresh()
   Return(.t.)
Endif
*/

DbSelectArea("SA1")
DbSetOrder(1)
If DbSeek(xFilial("SA1")+_cCodCli)
	_cLoja	  := SA1->A1_LOJA	
   _cNome     := SA1->A1_NOME
   _nPontSald := SA1->A1_PTATUFI
	oNome:Refresh()
	oPontSald:Refresh()
   Return(.t.)
EndIf

Return (.f.)
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ ValLoj() ³ Autor ³ Almeida               ³ Data ³ 27.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida loja do Cliente                      	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValLoj()

DbSelectArea("SA1")
DbSetOrder(1)
If DbSeek(xFilial("SA1")+_cCodCli+_cLoja)
   _cNome     := SA1->A1_NOME
   _nPontSald := SA1->A1_PTATUFI
	oNome:Refresh()
	oPontSald:Refresh()
   Return(.t.)
EndIf

Return(.F.)