#INCLUDE "HSPAHA57.ch"
#include "protheus.CH"
#include "colors.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA57  º Autor ³ Manoel             º Data ³  19/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastra de Assinatura Eletronica do Medico                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHA57()

cAlias := "GBJ"
Define  FONT oFnt4 NAME "Arial" BOLD

aRotina := { {OemtoAnsi(STR0001),"axPesqui" , 0 , 1}    ,;   // "Pesquisar" //"Pesquisar"
{OemtoAnsi(STR0002),"HSAHA57(3)", 0 , 4}} //"Cadastrar"

cCadastro  := OemToAnsi(STR0003) //"Assinatura Eletronica do Medico"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("GBJ")

mBrowse( 6, 1,22,75,"GBJ")

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSAHA57   º Autor ³ Manoel             º Data ³  19/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Assinatura Eletronica do Medico                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSAHA57()
Local i := 0
nOpcaS    := 0
cSenMed   := Space(06)
cCrm      := GBJ->GBJ_CRM
DbSelectArea("SRA")
DbSeek(xFilial("SRA")+GBJ->GBJ_CRM)
M->NomMed := SRA->RA_NOME
lPass:= .t.
If  !Empty(GBJ->GBJ_SENMED)
	DEFINE MSDIALOG oDlgS TITLE OemToAnsi(STR0003) From 5,14 to 11,76	of oMainWnd	  //"Assinatura Eletronica do Medico"
	
	@ 014,004 Say OemToAnsi(STR0004)    Size 40,9 OF oDlgS PIXEL COLOR CLR_BLUE //"Nro CRM"
	@ 014,038 MSGet oCrm    var cCrm      size 40,9 OF oDlgS PIXEL COLOR CLR_BLACK when .f.
	@ 014,092 MSGet oMed    var M->NomMed size 92,9 OF oDlgS PIXEL COLOR CLR_BLACK when .f.
	@ 027,004 Say OemToAnsi(STR0005)      Size 40,9 OF oDlgS PIXEL COLOR CLR_BLUE //"Senha Atual"
	@ 027,038 MSGet oSenMed var cSenha PASSWORD Valid FS_VldSen(1) size 40,9 OF oDlgS PIXEL COLOR CLR_BLACK 
	@ 027,092 Say OemToAnsi(STR0006)      Size 40,9 OF oDlgS PIXEL COLOR CLR_BLUE //"Nova Senha"
	@ 027,126 MSGet oSenNov var cSenha PASSWORD Valid FS_VldSen(2) size 40,9 OF oDlgS PIXEL COLOR CLR_BLACK 
	
	ACTIVATE MSDIALOG oDlgS CENTERED ON INIT EnchoiceBar(oDlgS,{|| nOpcaS := 1,oDlgS:End()},{|| oDlgS:End() })
Else
	DEFINE MSDIALOG oDlgS TITLE OemToAnsi(STR0003) From 5,14 to 11,76	of oMainWnd	  //"Assinatura Eletronica do Medico"
	
	@ 014,004 Say OemToAnsi(STR0004)    Size 40,9 OF oDlgS PIXEL COLOR CLR_BLUE //"Nro CRM"
	@ 014,038 MSGet oCrm    var cCrm      size 40,9 OF oDlgS PIXEL COLOR CLR_BLACK when .f.
	@ 014,092 MSGet oMed    var M->NomMed size 92,9 OF oDlgS PIXEL COLOR CLR_BLACK when .f.
	@ 027,004 Say OemToAnsi(STR0006)       Size 40,9 OF oDlgS PIXEL COLOR CLR_BLUE //"Nova Senha"
	@ 027,038 MSGet oSenMed var cSenha PASSWORD size 40,9 OF oDlgS PIXEL COLOR CLR_BLACK 
	
	ACTIVATE MSDIALOG oDlgS CENTERED ON INIT EnchoiceBar(oDlgS,{|| nOpcaS := 1,oDlgS:End()},{|| oDlgS:End() })
Endif	
If nOpcaS == 1 
   cSenMed := ""
   for i = 1 to Len(Alltrim(cSenha))
       cSenMed := cSenMed + chr(asc(Subs(cSenha,i,1))+92)
   Next
   RecLock("GBJ",.f.)
   GBJ->GBJ_SENMED := cSenMed
   MsUnlock()
Endif                    
                    
Return nil

Static Function FS_VldSen(cPar)
Local i :=0
If  cPar == 1
	If lPass
		cSenMed := ""
		for i = 1 to Len(Alltrim(cSenha))
		    cSenMed := cSenMed + chr(asc(Subs(cSenha,i,1))+92)
		Next
		
		If  !Empty(GBJ->GBJ_SENMED)
			If cSenMed <> Alltrim(GBJ->GBJ_SENMED)
			   HS_MsgInf(STR0007, STR0008, STR0003) //"Assinatura Atual Inválida!"###"Atenção"###"Assinatura Eletronica do Medico"
			   Return .f.
			Endif
		Endif	
	Endif   
Else	
    lPass := .f.
Endif
return .t.