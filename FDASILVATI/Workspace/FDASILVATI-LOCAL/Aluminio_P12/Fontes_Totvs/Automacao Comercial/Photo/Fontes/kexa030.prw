#INCLUDE "Fivewin.ch"
#INCLUDE "siga.ch"                                                                                    
#INCLUDE "kexa030.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA030  บ Autor ณ Daniel G.Jr.       บ Data ณ  21/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tela para Controle de envelopes terceirizados e sua devida บฑฑ
ฑฑบ          ณ Precificacao                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao ณ Kelly Christine - 11/09/2000                               บฑฑ
ฑฑบ          ณ -  Inclusao do Codigo e Nome do  Cliente  na  Inclusao  de บฑฑ
ฑฑบ          ณ    Envelopes nas Guias (PA4);                              บฑฑ
ฑฑบ          ณ -  Inclusao da Rotina MBrowse, para tratamento e  visuali- บฑฑ
ฑฑบ          ณ    zacao de Guias Baixadas (PA3_FLAGBX);                   บฑฑ
ฑฑบ          ณ -  Disponibilizado no Menu a Rotina de Impressao de Guias. บฑฑ
ฑฑบ          ณ -  Inclusao da Funcao "PesqEnv", que  e  executada  quando บฑฑ
ฑฑบ          ณ    existe mais de um envelope com o mesmo numero, para que บฑฑ
ฑฑบ          ณ    o usuario possa escolher qual envelope a  ser  incluido บฑฑ
ฑฑบ          ณ    no Guia.                                                บฑฑ
ฑฑบAlteracao ณ Marcos Farineli - 04/10/2000                               บฑฑ
ฑฑบ          ณ -  Exclusao das funcoes de validacao VaLin31 e VaLin32 e   บฑฑ
ฑฑบ          ณ    transformacao em Function para ajuste de N/C na    บฑฑ
ฑฑบ          ณ    selecao do aCols no multiline da baixa                  บฑฑ
ฑฑบAlteracao ณ Marcos Farineli - 31/10/2000                               บฑฑ
ฑฑบ          ณ -  Inclusao de validacao de guias nao existentes na baixa  บฑฑ
ฑฑบ          ณ    das mesmas.                                             บฑฑ
ฑฑบ          ณ -  Validacao de existencia de servicos condicionada ao pa_ บฑฑ
ฑฑบ          ณ    rametro MV_SERVCLA                                      บฑฑ
ฑฑบAlteracao ณ Mauricio  Canalle - 30/05/2001                             บฑฑ
ฑฑบ          ณ -  Permitir a inclusao de envelopes precificados na guia   บฑฑ
ฑฑบ          ณ    de remessa de envelopes para terceiros PA1_FLGSTA = "P" บฑฑ
ฑฑบ          ณ    e tratar a mesma situacao nas baixas e cancelamentos    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA030()

//Substitui o KEXA030 com as novas funcionalidades da versao 7.10
KEXA030A()

/*
Local aFixe       := { { OemToAnsi(STR001),"PA3_DATA    " },;	  // Data
								{ OemToAnsi(STR002),"PA3_GUIA    " },;	  // Guia
								{ OemToAnsi(STR003),"PA3_RESPON  " },;	  // Responsavel
								{ OemToAnsi(STR004),"PA3_PRESTA  " },;    // Prestador
								{ OemToAnsi(STR053),"PA3_LOJA    " },;    // Loja
								{ OemToAnsi(STR005),"PA3_TRANSP  " } }    // Transporte
Private cCadastro := OemToAnsi(STR006)   // Controle de Envelopes Enviados a Terceiros
Private aRotina   := { { OemToAnsi(STR007),"AxPesqui"  , 0 , 1},;	  	// Pesquisa
								{ OemToAnsi(STR008),"KEXA031" , 0 , 3},;	  	// Registra
								{ OemToAnsi(STR009),"KEXA032" , 0 , 4},;  	// Baixa
								{ OemToAnsi(STR010),"KEXA031" , 0 , 5},;  	// Cancela Guia
								{ OemToAnsi(STR011),"KEXA033" , 0 , 4},; 	// Cancela Baixa
								{ OemToAnsi(STR060),"KEXR170" , 0 , 6},;  	// Impressao
								{ OemToAnsi(STR067),"KEXA460" , 0 , 7}}  	// Exportacao
//								{ OemToAnsi(STR068),"KEXA470" , 0 , 8} }  	// Importacao
								
Public lCanBx								
Public nOpcx
Public aCols	   := {}
Public aColsClone := {}
Public aHeader 	:= {}
Public lAlt 	   := .F.
Public cGuia
Public aCondicao  := 	{ OemToAnsi(STR026),OemToAnsi(STR027),OemToAnsi(STR028),OemToAnsi(STR029),OemToAnsi(STR030),OemToAnsi(STR031),OemToAnsi(STR032) }
							   // "Cancelado","Env.Terceiros","Ja entregue","Precificado","Registrado","Faturado","Ret.Terceiros"

Private nBaixa		:= 0
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณmBrowse                                         					  ณ
//ณQuando a Guia estiver baixada, o campo PA3_FLAGBX estara igual a ณ
//ณ"S" e, portanto, no mBrowse aparecera a bolinha vermelha. Quando ณ
//ณa Guia ainda nao estiver Baixada, o campo PA3_FLAGBX estara igualณ
//ณa " " e, portanto, aparecera a bolinha verde.                    ณ
//ณUma Guia somente e' considerada Baixada quando todos os seus     ณ
//ณenvelopes estiverem baixados.                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
mBrowse( 6, 1,22,75,"PA3",aFixe,"PA3_FLAGBX")
*/
Return(.t.)         
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA031  บ Autor ณ Daniel G.Jr.       บ Data ณ  19/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ FUNCAO QUE REGISTRA AS GUIAS DE ENVIO DE ENVELOPES TERCEI- บฑฑ
ฑฑบ          ณ RIZADOS                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA031(cAlias,nReg,nOpcx)
                     
Local   nLIn      := 0
LocaL   nUsado    := 0
Local   aArea     := GetArea()
Local   I, lGrava := .F.
Local   nOpca     := 0
Private dDtainc   := dDatabase
Private cRespon   := Criavar("PA3_RESPON")
Private cPresta   := CriaVar("PA3_PRESTA")	//"000001"
Private cLoja     := CriaVar("PA3_LOJA")		//"01"
Private cNomePres := Space(30)
Private cTransp   := Criavar("PA3_TRANSP")
Private cNomeTran := Space(30)
Private nPosDtreto:= 0,nPosDtbaix:= 0
Private nPosRespbx:= 0,	nPosCodCli:= 0, nPosKEXF690:= 0                        
Private nPosNomCli:= 0                        
Private nOpcMenu  := nOpcx
Private nBx		   := 0
Private oGet,oDlg
//Private Inclui    :=.T.
                           
//DBGOTO(NREG)
//cPresta   := PA3->PA3_PRESTA
//cLoja     := PA3->PA3_LOJA

cGuia    := GetSx8Num("PA3","PA3_GUIA")     
aCols		:=	{}
aHeader 	:=	{}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriar os campos de cabecalho do  Acols            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
Dbseek("PA4")
Do While !EOF() .and. X3_ARQUIVO == "PA4"
	IF (X3Uso(x3_usado) .And. INCLUI .And.;
	   Trim(X3_CAMPO)$"PA4_ENVELO|PA4_DTRETO|PA4_CODCLI|PA4_LOJA|PA4_NOMCLI").Or.;
		(!INCLUI .And. (Trim(X3_CAMPO)$"PA4_ENVELO|PA4_DTRETO|PA4_CODCLI|PA4_NOMCLI|PA4_LOJA|PA4_DTBAIX|PA4_RESPBX")) 
		nUsado := nUsado + 1
		If Trim(X3_CAMPO)$"PA4_DTRETO"            //"PA4_ENVELO/PA4_CODCLI/PA4_LOJA"
			AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, "KEXVServ()",;
			X3_USADO, X3_TIPO, X3_ARQUIVO })
		Else	
			AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, X3_VALID,;
			X3_USADO, X3_TIPO, X3_ARQUIVO })
		EndIf
	EndIf
	SX3->(DBSkip())
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posicionamento de campos no aHeader                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPosEnvelo :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_ENVELO"})
nPosDtreto :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_DTRETO"})
nPosCodCli :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_CODCLI"})
nPosKEXF690 :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_LOJA"})
nPosNomCli :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_NOMCLI"})

If INCLUI
	AADD(aCols,Array(Len(aHeader)+1))
	nLin := Len(aCols)
   aCols[nLin,nPosEnvelo]      	:= space(10)
	aCols[nLin,nPosCodCli]			:= Space(6)
	aCols[nLin,nPosKEXF690]			:= Space(2)
	aCols[nLin,Len(aHeader)+1] 	:= .F.
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBusca dados da Transportadora conforme parametro MV_TRANGIA ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	TransGuia()
Else                            
	cGuia	     := 	PA3->PA3_GUIA
	nPosDtbaix :=	aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_DTBAIX"})
	nPosRespbx :=	aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_RESPBX"})
 	Busca31()
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ           M o n t a    a    T e l a                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR006) From 8.1,10.3 To 27.1,90.3 OF oMainWnd
												   // Controle de Envelopes Enviados a Terceiros
@ 1.4,01 	Say 	OemToAnsi(STR002) Size 50,8 // Guia
@ 1.4,4.4 	MsGet cGuia             SIZE 30,8 When .F.                        // Valid(Busca31()) SIZE 30,8 F3 "PA3"
@ 1.4,15 	Say  	OemToAnsi(STR001)	Size 45,8    // Data
@ 1.4,18 	MsGet dDtainc VALID(NaoVazio())	SIZE 50,8 When .F.
@ 1.4,28 	Say 	OemToAnsi(STR003) Size 50,8    // Responsavel
@ 1.4,33.2	MsGet cRespon WHEN .F. 	SIZE 50,8
@ 2.4,01 	Say 	OemToAnsi(STR004) Size 50,8    // Prestador
@ 2.4,4.4 	MsGet cPresta  Valid (ExistCpo("SA2")) SIZE 30,8 F3 "FOR" When INCLUI
@ 2.4,7.8	MsGet cLoja    Valid(KEXE30A() .and. NaoVazio()) SIZE 20,8  When INCLUI    //Loja
@ 2.4,9.2 	MsGet cNomePres 		  	Size 90,8 When .F.
@ 2.4,21 	Say 	OemToAnsi(STR005)	Size 50,8    // Transporte                             
@ 2.4,24.4 	MsGet cTransp  Valid(KEXE30B())  SIZE 30,8 F3 "SA4" When INCLUI
@ 2.4,28.2 	MsGet cNomeTran 		  	Size 90,8 When .F.

oGet:=MsGetDados():New(43,5,137,315,nOpcx,"VaLin31()","TudoOKVal()","",.t.,,)
//oGet:oBrowse:bLostFocus :={ || Valin31() }  // Caso perca o foco efetua a validacao total
oGet:oBrowse:bDelete :={ || aCols[n,Len(Acols[n])]:=!aCols[n,Len(Acols[n])],oGet:LinhaOk(),oGet:oBrowse:Refresh(.F.)}
oGet:oBrowse:bEditCol:={ || oGet:LinhaOk()}
// oGet:oBrowse:bDblClick:=KEXA020("P","PA4_ENVELO")  // Chama Rotina de Precificacao caso haja Duplo Clique

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {||nopca:=1,If(TudoOKVal(),oDlg:End(),nOpca:=0)} ,  {||nopca:=0,oDlg:End()} )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Chama rotina de gravacao do Acols                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpca = 1
   lgrava := .F.
   For I:= 1 To Len(Acols) // Verifica registros deletados
       If !(aCols[I][Len(aHeader)+1]) .and. !Empty(aCols[I][nPosEnvelo])
	      lgrava:= .T.
	   Endif
   Next

   If lgrava
      Grava31(nOpcx)
      nOpca:=0
   EndIf
Endif

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Grava31  บ Autor ณ Daniel G.Jr.       บ Data ณ  22/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava  o aCols e reinicia                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Grava31(nOpcx)

//Local dDtainc := M->dDtainc
//Local cRespon := M->cRespon
//Local cGuia   := M->cGuia
//Local cPresta := M->cPresta
//Local cLoja   := M->cLoja
//Local cTransp := M->cTransp               
Local aArea   := GetArea()
Local cCond             
Local nPos    := 0
Local nT

If Len(aCols)==0
	MsgAlert( OemToAnsi(STR033),OemToAnsi(STR034) )
	 			  //"Nao foi informado nenhum Envelope nesta Guia!"+CHR(13)+"Esta Guia nao sera gravada!","Atencao!"
	Return(.F.)
EndIf

If !INCLUI .And. nBx>0
	MsgAlert( OemToAnsi(STR052),OemToAnsi(STR034) )
			//"Esta Guia ja possui Envelopes Baixados!"+CHR(13)+"Esta Guia nao sera Cancelada!","Atencao!"
	Return(.F.)
EndIf

For nT = 1 to len(aCols)
	cCond := ""
	dbSelectArea("PA4")
	dbSetOrder(1)	// FILIAL+GUIA+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
	If Dbseek(xFilial("PA4")+cGuia+aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosKEXF690])
		RecLock("PA4",.F.)

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Se linha foi deletada ou Opcao == Cancela Guia         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nOpcx == 4
			PA4->(dbDelete())
//			cCond := "R"
			cCond := UltStatus(aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosKEXF690])
			nPos ++
		EndIf
		If nOpcx == 2 .And. lAlt .And. aCols[nT][Len(aHeader)+1]
           PA4->(DbDelete())
//         cCond := "R"
	        cCond := UltStatus(aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosKEXF690])
           nPos ++					 
		EndIf
		MsUnlock()
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Se opcao == Registra                                   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nOpcx == 2 .And. !aCols[nT][Len(aHeader)+1]
			RecLock("PA4",.T.)
			Field->PA4_FILIAL   := xFilial("PA4")
			Field->PA4_GUIA     := cGuia  
			Field->PA4_ENVELO   := aCols[nT][nPosEnvelo]
			Field->PA4_DTRETO   := aCols[nT][nPosDtReto]
			Field->PA4_CODCLI   := aCols[nT][nPosCodCli]
			Field->PA4_LOJA     := aCols[nT][nPosKEXF690]
			Field->PA4_NOMCLI   := aCols[nT][nPosNomCli]
			MsUnLock()
			cCond	:=	"E"
		EndIf
	EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Regrava condicao do envelope                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(cCond)
		dbSelectArea("PA1")
		dbSetOrder(1)	// FILIAL+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
		If dbSeek(xFilial("PA1")+aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosKEXF690])
         RecLock("PA1",.F.)
     		PA1->PA1_FLGSTA := cCond
			MsUnlock()
		EndIf
//		GrvAudito(dDataBase,aCols[nT][nPosEnvelo],cCond,cRespon,aCols[nT][nPosCodCli],aCols[nT][nPosKEXF690])
		GravaPA5(dDataBase,aCols[nT][nPosEnvelo],cCond,cRespon,aCols[nT][nPosCodCli],aCols[nT][nPosKEXF690],xFilial("PA5"),Time())
	EndIf
Next NT

dbSelectArea("PA3")
dbSetOrder(1)	// FILIAL+GUIA
If dbSeek(xFilial("PA3")+cGuia)
	RecLock("PA3",.F.)
	If nOpcx == 2
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//| Grava registro na tabela PA3 se opcao == Registra	  |
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	   If nPos == Len(aCols)
	   	PA3->(dbDelete())
	   Else
	      Field->PA3_FILIAL  	:= xFilial("PA3")
			Field->PA3_DATA	  	:=	dDtainc
			Field->PA3_RESPON	  	:=	cRespon
			Field->PA3_PRESTA	  	:=	cPresta
			Field->PA3_LOJA    	:=	cLoja
			Field->PA3_TRANSP	   :=	cTransp
		EndIf
	ElseIf nOpcx == 4
		PA3->(dbDelete())
	EndIf		
	MsUnlock()
Else
	If nOpcx == 2
		RecLock("PA3",.T.)
		Field->PA3_FILIAL   	:= xFilial("PA3")
		Field->PA3_GUIA		:= cGuia
		Field->PA3_DATA		:= dDtainc
		Field->PA3_RESPON	   := cRespon
		Field->PA3_PRESTA	   := cPresta
		Field->PA3_LOJA     	:= cLoja
		Field->PA3_TRANSP	   := cTransp
		MsUnlock()
	   ConfirmSX8("PA3","PA3_GUIA")
	EndIf
EndIf

cGuia     := GetSx8Num("PA3","PA3_GUIA")
cRespon   := Criavar("PA3_RESPON")
cPresta   := Criavar("PA3_PRESTA")	//"000001"  
Cloja     := Criavar("PA3_LOJA")   //"01"      
cNomePres := Space(30)
cTransp   := Criavar("PA3_TRANSP")
cNomeTran := Space(30)
aCols	    := {}
   
RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Busca31  บ Autor ณ Daniel G.Jr.       บ Data ณ  22/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta o Acols                                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Busca31()

Local nY :=	0                                           

nBx := 0

dbSelectArea("PA3")
dbSetOrder(1)	// FILIAL+GUIA
DbGotop()

IF Dbseek(xFilial("PA3")+cGuia)
   lAlt  := .T.
	aCols := {}
	dbSelectArea("PA4")
	dbSeek(xFilial("PA4")+PA3->PA3_GUIA,.T.)
	Do While (xFilial("PA4")+PA4->PA4_GUIA == xFilial("PA3")+cGuia) .And. !EOF()
		AADD(aCols,Array(Len(aHeader)+1))
		nLin := Len(aCols)
		aCols[nLin,nPosEnvelo]    	:= PA4->PA4_ENVELO
		aCols[nLin,nPosDtreto]	  	:= PA4->PA4_DTRETO
    	aCols[nLin,nPosCodCli]    	:= PA4->PA4_CODCLI
    	aCols[nLin,nPosKEXF690]    	:= PA4->PA4_LOJA  
		aCols[nLin,nPosNomCli]    	:= PA4->PA4_NOMCLI

		If !INCLUI
			aCols[nLin,nPosDtbaix]		:=	PA4->PA4_DTBAIX
			aCols[nLin,nPosRespbx]		:=	PA4->PA4_RESPBX
			nBx := nBx + If(!Empty(PA4->PA4_DTBAIX),1,0)
		EndIf

		aCols[nLin,Len(aHeader)+1]  := .F.
		PA4->(DbSkip())
	Enddo            
	cRespon   := PA3->PA3_RESPON
	cPresta   := PA3->PA3_PRESTA
	cLoja     := PA3->PA3_LOJA
	cTransp   := PA3->PA3_TRANSP                        
	
	aArea := GetArea()
	
	dbSelectArea("SA2")           
	dbSetOrder(1)
	If dbSeek(xFilial("SA2")+cPresta+cLoja)
		cNomePres := SA2->A2_NOME
	EndIf
	
	dbSelectArea("SA4")           
	dbSetOrder(1)
	If dbSeek(xFilial("SA4")+cTransp)
		cNomeTran := SA4->A4_NOME
	EndIf
	
	RestArea(aArea)
	
//	M->PA4_ENVELO := aCols[1][nPosEnvelo]
Else
  If Empty( AllTrim(aCols[1][nPosEnvelo]) )  
     lAlt     := .F.
     aCols    := {} 
	  AADD(aCols,Array(Len(aHeader)+1))
	  nLin := Len(aCols)
	  aCols[nLin,nPosEnvelo]      := space(10)
	  aCols[nLin,Len(aHeader)+1] := .F.
  EndIF	
Endif

aColsClone := aClone(aCols)

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA032  บ Autor ณ Daniel G.Jr.       บ Data ณ  19/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ FUNCAO QUE REGISTRA AS BAIXAS NA GUIA DE ENVELOPES TERCEI- บฑฑ
ฑฑบ          ณ RIZADOS                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA032(cAlias,nReg,nOpcx)

Local   nLIn      := 0
LocAL   nUsado    := 0
Local   aArea     := GetArea()
Local	  nMax, nTamaCols
Local   nOpca     := 0
Private dDtainc   := dDatabase
Private cRespon   := Criavar("PA3_RESPON")
Private cPresta   := Criavar("PA3_PRESTA")		//"000001" 
Private cLoja     := Criavar("PA3_LOJA")		//"01"     
Private cNomePres := Space(30)
Private cTransp   := Criavar("PA3_TRANSP")
Private cNomeTran := Space(30)
Private nPosEnvelo:= 0,		nPosDtreto:= 0,	nPosDtbaix:= 0
Private nPosRespbx:= 0,		nPosCodCli:= 0,	nPosNomCli:= 0
Private nPosKEXF690:= 0 
Private nOpcMenu  :=	nOpcx        
Private oGet,oDlg
Private lBus32
             
lCanBx := .F.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefinicao das Teclas de Atalho do Sistemaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Set Key VK_F7  to TeclaPF7()
Set Key VK_F8  to TeclaPF8()

aCols	:=	{}
aHeader	:=	{}	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriar os campos de cabecalho do  Acols            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
DbSetOrder(1)
Dbseek("PA4")
Do While !EOF() .and. X3_ARQUIVO == "PA4"
	IF (X3Uso(x3_usado) .And. Trim(X3_CAMPO)$"PA4_ENVELO|PA4_DTRETO|PA4_CODCLI|PA4_NOMCLI|PA4_LOJA|PA4_DTBAIX|PA4_RESPBX")
		nUsado := nUsado + 1
		AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE,;
		X3_TAMANHO, X3_DECIMAL, X3_VALID,;
		X3_USADO, X3_TIPO, X3_ARQUIVO })
	EndIf
	SX3->(DBSkip())
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posicionamento de campos no aHeader                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPosEnvelo :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_ENVELO"})
nPosDtbaix :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_DTBAIX"})
nPosDtreto :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_DTRETO"})
nPosRespbx :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_RESPBX"})
nPosCodCli :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_CODCLI"})
nPosKEXF690 :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_LOJA"})
nPosNomCli :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_NOMCLI"})

If INCLUI
	AADD(aCols,Array(Len(aHeader)+1))
	nLin := Len(aCols)
	aCols[nLin,nPosEnvelo]      := space(10)
	aCols[nLin,nPosDtbaix]      := dDataBase 
	aCols[nLin,Len(aHeader)+1] := .F.
Else                            
	cGuia	 := PA3->PA3_GUIA
 	lBus32 := Busca32()
EndIf    

//Sai caso todos os envelopes da guia ja foram baixados
If !lBus32
   MsgAlert(OemToAnsi(STR054)+cGuia+OemToAnsi(STR055),OemToAnsi(STR034))
   		   //"Todos os envelopes da guia "   " ja foram baixados!","Atencao!"
   Return
EndIf

nMax := nTamaCols := Len(aColsClone)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ           M o n t a    a    T e l a                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR006) From 8.1,10.3 To 28.1,90.3 OF oMainWnd
												   // Controle de Envelopes Enviados a Terceiros
@ 1.4,01 	Say 	OemToAnsi(STR002) Size 50,8 // Guia
@ 1.4,4.4 	MsGet cGuia   SIZE 30,8 When .F.		//Valid(Busca32() .and. ExistCpo("PA3",cGuia,1) .and. NaoVazio()) SIZE 30,8 F3 "PA3"
@ 1.4,15 	Say  	OemToAnsi(STR001)	Size 45,8    // Data
@ 1.4,18 	MsGet dDtainc VALID(NaoVazio())	SIZE 50,8 When .F.
@ 1.4,28 	Say 	OemToAnsi(STR003) Size 50,8    // Responsavel
@ 1.4,33.2	MsGet cRespon WHEN .F. 	SIZE 50,8
@ 2.4,01 	Say 	OemToAnsi(STR004) Size 50,8    // Prestador
@ 2.4,4.4 	MsGet cPresta  Valid(KEXE30A()) SIZE 30,8 F3 "SA2" When .F.
@ 2.4,7.9  MsGet cLoja    SIZE 20,8  When .F.   //Loja
@ 2.4,9.2 	MsGet cNomePres 		  	Size 90,8 When .F.
@ 2.4,21 	Say 	OemToAnsi(STR005)	Size 50,8    // Transporte                             
@ 2.4,24.4 MsGet cTransp  Valid(KEXE30B())  SIZE 30,8 F3 "SA4" When .F.
@ 2.4,28.2 MsGet cNomeTran 		  	Size 90,8 When .F.
@ 11,01	 	Say	OemToAnsi(STR051)	Size 50,8	 // [F7] - Teclar F7 para Precificacao
@ 11,14    Say  OemToAnsi("[F8] - Teclar F8 para Estorno")    Size 50,8   //"[F8] - Teclar F8 para Estorno"
@ 11,25    Say  OemToAnsi(STR057)   Size 50,8   //"[DEL] - Desconsidera Item para Baixa"

oGet:=MsGetDados():New(43,5,137,315,nOpcx,"VaLin32()",,"",.t.,,)
// oGet:oBrowse:bLostFocus :={ || ValidTud(nOpcx) }  // Caso perca o foco efetua a validacao total
oGet:oBrowse:bDelete :={ || aCols[n,Len(Acols[n])]:=!aCols[n,Len(Acols[n])],oGet:LinhaOk(),oGet:oBrowse:Refresh(.F.)}
oGet:oBrowse:bEditCol:={ || oGet:LinhaOk()}
oGet:nMax:=nTamaCols
// oGet:bDblClick:=Precifica()		//KEXA020("P","PA4_ENVELO")  // Chama Rotina de Precificacao caso haja Duplo Clique
// oGet:bMark:=Precifica()

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(oGet:TudoOk(),oDlg:End(),nOpca:=0)},{||nopca:=0,GravaE(),oDlg:End()})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Chama rotina de gravacao do Acols                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpca == 1
	Grava32(nOpcx)
EndIf

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Grava32  บ Autor ณ Daniel G.Jr.       บ Data ณ  22/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava  o aCols e reinicia                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Grava32(nOpcx)

//Local cRespon := M->cRespon
//Local cGuia   := M->cGuia
//Local cPresta := M->cPresta
//Local cLoja   := M->cLoja
//Local cTransp := M->cTransp               
Local aArea   := GetArea()
Local cCond             
Local nPos    := 0
Local nT

For nT = 1 to len(aCols)
	cCond := ""
	dbSelectArea("PA4")
	dbSetOrder(1) // FILIAL+GUIA+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
	If Dbseek(xFilial("PA4")+cGuia+aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosKEXF690]) .And. !aCols[nT][Len(aHeader)+1]
		RecLock("PA4",.F.)
		PA4->PA4_DTBAIX	:=		aCols[nT][nPosDtbaix]
		PA4->PA4_RESPBX	:=		aCols[nT][nPosRespbx]
		cCond  := "N"
		MsUnlock()
	EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Regrava condicao do envelope                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(cCond)
		dbSelectArea("PA1")
		dbSetOrder(1) // FILIAL+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
		If dbSeek(xFilial("PA1")+aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosKEXF690])
			RecLock("PA1",.F.)
			PA1->PA1_FLGSTA := cCond
			MsUnlock()
		EndIf
//		GrvAudito(dDataBase,aCols[nT][nPosEnvelo],cCond,cRespon,aCols[nT][nPosCodCli],aCols[nT][nPosKEXF690])
		GravaPA5(dDataBase,aCols[nT][nPosEnvelo],cCond,cRespon,aCols[nT][nPosCodCli],aCols[nT][nPosKEXF690],xFilial("PA5"),Time())		
	EndIf
Next NT

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza o Flag de Baixa                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FlagBx(xFilial(),cGuia,1)

cGuia	    := Criavar("PA3_GUIA")
cRespon   := Criavar("PA3_RESPON")
cPresta   := Criavar("PA3_PRESTA")	//"000001" 
Cloja     := Criavar("PA3_LOJA")		//"01"     
cNomePres := Space(30)
cTransp   := Criavar("PA3_TRANSP")
cNomeTran := Space(30)
aCols	    := {}
   
RestArea(aArea)

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Busca32  บ Autor ณ Daniel G.Jr.       บ Data ณ  22/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta o Acols                                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Busca32()

Local nY:=0

dbSelectArea("PA3")
dbSetOrder(1)	// FILIAL+GUIA 
DbGotop()

IF Dbseek(xFilial("PA3")+cGuia)
	aCols := {}
	dbSelectArea("PA4")
	dbSetOrder(1) // FILIAL+GUIA+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
	dbSeek(xFilial("PA4")+PA3->PA3_GUIA,.T.)
	Do While xFilial("PA4")+PA4->PA4_GUIA == xFilial("PA3")+cGuia .And. !EOF()
	   If Empty(PA4->PA4_DTBAIX)
		   AADD(aCols,Array(Len(aHeader)+1))
		   nLin := Len(aCols)
		   aCols[nLin,nPosEnvelo]      	:= PA4->PA4_ENVELO
		   aCols[nLin,nPosDtreto]		  	:= PA4->PA4_DTRETO
		   aCols[nLin,nPosCodCli]		  	:= PA4->PA4_CODCLI
  		   aCols[nLin,nPosKEXF690]		  	:= PA4->PA4_LOJA  
		   aCols[nLin,nPosNomCli]		  	:= PA4->PA4_NOMCLI
		   aCols[nLin,nPosDtbaix]			:=	 dDataBase
		   aCols[nLin,nPosRespbx]			:= Substr(CUSUARIO,7,13)
		   aCols[nLin,Len(aHeader)+1]   := .F.
	   EndIf	
		PA4->(DbSkip())
	Enddo
	//Caso todos os envelopes estejam baixados retorna falso            
	If Len(aCols) = 0
	   Return(.F.)
	EndIf   
	cRespon   := PA3->PA3_RESPON
	cPresta   := PA3->PA3_PRESTA
	cLoja     := PA3->PA3_LOJA
	cTransp   := PA3->PA3_TRANSP
	
	aArea     := GetArea()
	
	dbSelectArea("SA2")           
	dbSetOrder(1)
	If dbSeek(xFilial("SA2")+cPresta+cLoja)
		cNomePres := SA2->A2_NOME
	EndIf
	
	dbSelectArea("SA4")           
	dbSetOrder(1)
	If dbSeek(xFilial("SA4")+cTransp)
		cNomeTran := SA4->A4_NOME
	EndIf
	
	RestArea(aArea)
	
	M->PA4_ENVELO := aCols[1][nPosEnvelo]
Else  
   aCols := {} 
	AADD(aCols,Array(Len(aHeader)+1))
	nLin  := Len(aCols)
	aCols[nLin,nPosEnvelo]      := space(10)
	aCols[nLin,Len(aHeader)+1] := .F.
Endif

aColsClone := aClone(aCols)

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXE30A   บ Autor ณ Daniel G.Jr.       บ Data ณ  22/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ FUNCAO QUE VERIFICA SE EXISTE FORNECEDOR, E RETORNA SEU    บฑฑ
ฑฑบ          ณ NOME                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function KEXE30A()
     
Local aArea := {}
                            
aArea := GetArea()

dbSelectArea("SA2")           
dbSetOrder(1)
If dbSeek(xFilial("SA2")+cPresta+cLoja)
	cNomePres := SA2->A2_NOME
	RestArea(aArea)
   Return (.T.)
Else
   MsgAlert( OemToAnsi(STR035),OemToAnsi(STR034) )
    			  // "Prestador nao cadastrado!","Atencao!"
   RestArea(aArea)
   Return (.F.)
EndIf         

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXE30B   บ Autor ณ Daniel G.Jr.       บ Data ณ  22/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ FUNCAO QUE VERIFICA SE EXISTE TRANSPORTADORA, E RETORNA    บฑฑ
ฑฑบ          ณ SEU NOME  	                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function KEXE30B()
     
Local aArea := {}
                            
aArea := GetArea()

dbSelectArea("SA4")           
dbSetOrder(1)
If dbSeek(xFilial("SA4")+cTransp)
	cNomeTran := SA4->A4_NOME
	RestArea(aArea)
   Return (.T.)
Else
   MsgAlert( OemToAnsi(STR036),OemToAnsi(STR034) )
              // "Transportador nao cadastrado!","Atencao!"
   RestArea(aArea)
   Return (.F.)
EndIf         

Return(.T.)
/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ                     	
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณButtonBar ณ Autor ณ Almeida        	     | Data ณ 21/07/00 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Mostra a barra de ferramentas em tela		    		        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Generico 								  				  				  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ButtonBar2(oDlg,bOk,bCancel)

Local oBar, bSet15, bSet24, lOk
Local lVolta :=.F.
Local oBtCan 
Local cCan := "C"

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg
//DEFINE BUTTON RESOURCE "S4WB005N" OF oBar ACTION NaoDisp() TOOLTIP OemToAnsi(STR018)       // Recortar
//DEFINE BUTTON RESOURCE "S4WB006N" OF oBar ACTION NaoDisp() TOOLTIP OemToAnsi(STR019)       // Copiar
//DEFINE BUTTON RESOURCE "S4WB007N" OF oBar ACTION NaoDisp() TOOLTIP OemToAnsi(STR020)       // Colar
DEFINE BUTTON RESOURCE "S4WB008N" OF oBar GROUP ACTION Calculadora() TOOLTIP OemToAnsi(STR021)  // Calculadora...
//DEFINE BUTTON RESOURCE "S4WB009N" OF oBar ACTION Agenda() TOOLTIP OemToAnsi(STR022)        // Agenda...
DEFINE BUTTON RESOURCE "S4WB016N" OF oBar GROUP ACTION HelProg() TOOLTIP OemToAnsi(STR023)  // Help de Programa...

oBar:nGroups += 2
DEFINE BUTTON oBtOk RESOURCE "OK" OF oBar GROUP ACTION (lLoop:=lVolta,lOk:=Eval(bOk)) TOOLTIP OemToAnsi(STR024)         //"Ok - <Ctrl-O>")
SetKEY(15,oBtOk:bAction)
DEFINE BUTTON oBtCan RESOURCE "CANCEL" OF oBar ACTION ( lLoop:=.f.,Eval(bCancel),ButtonOff(bSet15,bSet24,.T.)) TOOLTIP OemToAnsi(STR025)  //"Cancelar - <Ctrl-X>"
SetKEY(24,oBtCan:bAction)

oDlg:bSet15 := oBtOk:bAction
oDlg:bSet24 := oBtCan:bAction

oBar:bRClicked := {|| AllwaysTrue()}

Return nil
/*/                                                                          
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณTeclaF7   | Autor ณ Ronaldo               | Data ณ 28/07/00 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Chama a tela de precificacao qdo teclar [F7]				  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ KODAK	   												  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/  
Static Function TeclaPF7

Local cEnvelo  ,cCodCli, cKEXF690
Local aBacCols := Aclone(aCols)
Local	aBacHea  := Aclone(aHeader)  //Guarda aCols e aHeader da Guia
Local aAreaPF7 :={}
Local CopiaN   := n

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posicionamento de campos no aHeader                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPosEnvelo 	:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_ENVELO"})
nPosCodCli  := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_CODCLI"})
nPosKEXF690  := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_LOJA"})

cEnvelo  	:= aCols[n][nPosEnvelo]  //Guarda numero do envelope que esta posicionado na Guia
cCodCli		:= aCols[n][nPosCodCli]  //Guarda o codigo do cliente do envelope que esta posicionado na Guia
cKEXF690		:= aCols[n][nPosKEXF690]  //Guarda a loja do cliente do envelope que esta posicionado na Guia

aCols   := {} //Zera aCols
aHeader := {} //Zera aHeader

Set Key VK_F7  to 
Set Key VK_F8  to 

oGet:oBrowse:LDisablePaint:= .T.   //Desabilita pintura da tela do Windows

If !aBacCols[n][Len(aBacHea)+1]
	aAreaPF7 := GetArea()
	Kexa020("P",cEnvelo,cCodCli,cKEXF690)  //Tipo , Numero do Envelope, Codigo Cliente, Loja Cliente   
	RestArea(aAreaPF7)        
EndIf	

Set Key VK_F7  to TeclaPF7()
Set Key VK_F8  to TeclaPF8()

oGet:oBrowse:LDisablePaint:= .F.  //Habilita pintura da tela do Windows
aCols   := Aclone(aBacCols)        //Retorna aCols da Guia
aHeader := Aclone(aBacHea)         //Retorna aHeader da Guia
n:=CopiaN

Return                  
/*/                                                                          
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณTeclaF8   | Autor ณ Ronaldo               | Data ณ 28/07/00 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Chama a tela de estorno qdo teclar [F7]			    	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ KODAK	   												  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/  
Static Function TeclaPF8

Local aBacCols := Aclone(aCols), aBacHea := Aclone(aHeader)  //Guarda aCols e aHeader da Guia
Local cEnvelo  ,cCodCli, cKEXF690
Local aAreaPF8 := {}
Local CopiaN   := n

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posicionamento de campos no aHeader                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPosEnvelo  := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_ENVELO"})
nPosCodCli  := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_CODCLI"})
nPosKEXF690  := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_LOJA"})

cEnvelo     := aCols[n][nPosEnvelo]  //Guarda numero do envelope que esta posicionado na Guia
cCodCli		:= aCols[n][nPosCodCli]  //Guarda o codigo do cliente do envelope que esta posicionado na Guia
cKEXF690		:= aCols[n][nPosKEXF690]  //Guarda a loja do cliente do envelope que esta posicionado na Guia

aCols   := {} //Zera aCols
aHeader := {} //Zera aHeader  

Set Key VK_F7  to 
Set Key VK_F8  to         

oGet:oBrowse:LDisablePaint:= .T.   //Desabilita pintura da tela do Windows

If !aBacCols[n][Len(aBacHea)+1]
   aAreaPF8 := GetArea()
   Kexa020("C",cEnvelo,cCodCli,cKEXF690)  //Tipo , Numero do Envelope , Codigo Cliente, Loja Cliente     
   RestArea(aAreaPF8)
Endif
   
Set Key VK_F7  to TeclaPF7()
Set Key VK_F8  to TeclaPF8()        

oGet:oBrowse:LDisablePaint:= .F.  //Habilita pintura da tela do Windows

aCols   := Aclone(aBacCols)    //Retorna aCols da Guia
aHeader := Aclone(aBacHea)     //Retorna aHeader da Guia
n:=CopiaN
//aCols[n,Len(aHeader)+1] := .T.

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA033  บ Autor ณ Daniel G.Jr.       บ Data ณ  19/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ FUNCAO QUE CANCELA AS BAIXAS NA GUIA DE ENVELOPES TERCEI-  บฑฑ
ฑฑบ          ณ RIZADOS                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA033(cAlias,nReg,nOpcx)

Local   nLIn      := 0
LocAL   nUsado    := 0
Local   aArea     := GetArea()
Local	  nMax, nTamaCols
Local   nOpca     := 0
Private dDtainc   := dDatabase
Private cRespon   := Criavar("PA3_RESPON")
Private cPresta   := Criavar("PA3_PRESTA")		//"000001"  
Private cLoja     := Criavar("PA3_LOJA")		//"01"      
Private cNomePres := Space(30)
Private cTransp   := Criavar("PA3_TRANSP")
Private cNomeTran := Space(30)
Private nPosEnvelo:= 0,	nPosDtreto:= 0,	nPosDtbaix:= 0
Private nPosCodCli:= 0,	nPosNomCli:= 0,	nPosRespbx:= 0 
Private nPosKEXF690:= 0
Private nOpcMenu  :=	nOpcx        
Private oGet,oDlg
Private lBus33

lCanBx := .T.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefinicao das Teclas de Atalho do Sistemaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Set Key VK_F7  to TeclaPF7()
Set Key VK_F8  to TeclaPF8()

aCols		:=	{}
aHeader	:=	{}	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriar os campos de cabecalho do  Acols            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
Dbseek("PA4")
Do While !EOF() .and. X3_ARQUIVO == "PA4"
	IF (X3Uso(x3_usado) .And. Trim(X3_CAMPO)$"PA4_ENVELO|PA4_DTRETO|PA4_CODCLI|PA4_NOMCLI|PA4_LOJA|PA4_DTBAIX|PA4_RESPBX")
		nUsado := nUsado + 1
		AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE,;
		X3_TAMANHO, X3_DECIMAL, X3_VALID,;
		X3_USADO, X3_TIPO, X3_ARQUIVO })
	EndIf
	SX3->(DBSkip())
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posicionamento de campos no aHeader                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPosEnvelo :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_ENVELO"})
nPosDtbaix :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_DTBAIX"})
nPosCodCli :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_CODCLI"})
nPosKEXF690 :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_LOJA"})
nPosNomCli :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_NOMCLI"})
nPosDtreto :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_DTRETO"})
nPosRespbx :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_RESPBX"})

If INCLUI
	AADD(aCols,Array(Len(aHeader)+1))
	nLin := Len(aCols)
	aCols[nLin,nPosEnvelo]      := space(10)
	aCols[nLin,nPosDtbaix]      := CtoD("")
	aCols[nLin,Len(aHeader)+1] := .F.
Else                            
	cGuia	  	:= PA3->PA3_GUIA
 	lBus33 	:= Busca33()
EndIf    

//Sai caso nao existam envelopes baixados na Guia
If !lBus33
   MsgAlert(OemToAnsi(STR056)+cGuia,OemToAnsi(STR034))
   		   //"Nao existem envelopes baixados na guia ","Atencao!"
   Return
EndIf

nMax := nTamaCols := Len(aColsClone)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ           M o n t a    a    T e l a                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR006) From 8.1,10.3 To 28.1,90.3 OF oMainWnd
												   // Controle de Envelopes Enviados a Terceiros
@ 1.4,01 	Say 	OemToAnsi(STR002) Size 50,8 // Guia
@ 1.4,4.4 	MsGet cGuia   SIZE 30,8 When .F. 		//Valid(Busca33()) SIZE 30,8 F3 "PA3"
@ 1.4,15 	Say  	OemToAnsi(STR001)	Size 45,8    // Data
@ 1.4,18 	MsGet dDtainc VALID(NaoVazio()) SIZE 50,8 When .F.
@ 1.4,28 	Say 	OemToAnsi(STR003) Size 50,8    // Responsavel
@ 1.4,33.2	MsGet cRespon WHEN .F. 	SIZE 50,8
@ 2.4,01 	Say 	OemToAnsi(STR004) Size 50,8    // Prestador
@ 2.4,4.4 	MsGet cPresta  Valid(KEXE30A()) SIZE 30,8 F3 "SA2" When .F.
@ 2.4,7.9  MsGet cLoja    SIZE 20,8  When .F.   //Loja
@ 2.4,9.2 	MsGet cNomePres 		  	Size 90,8 When .F.
@ 2.4,21 	Say 	OemToAnsi(STR005)	Size 50,8    // Transporte                             
@ 2.4,24.4 MsGet cTransp  Valid(KEXE30B())  SIZE 30,8 F3 "SA4" When .F.
@ 2.4,28.2 MsGet cNomeTran 		  	Size 90,8 When .F.
@ 11,01	 	Say	OemToAnsi(STR051)	Size 50,8	 // [F7] - Teclar F7 para Precificacao
@ 11,14    Say  OemToAnsi("[F8] - Teclar F8 para Estorno")    Size 50,8   //"[F8] - Teclar F8 para Estorno"
@ 11,25     Say  OemToAnsi(STR058) Size 50,8   //"[DEL] - NAO Cancela a Baixa do Item"

oGet:=MsGetDados():New(43,5,137,315,nOpcx,"VaLin32()",,"",.t.,,)
// oGet:oBrowse:bLostFocus :={ || ValidTud(nOpcx) }  // Caso perca o foco efetua a validacao total
oGet:oBrowse:bDelete :={ || aCols[n,Len(Acols[n])]:=!aCols[n,Len(Acols[n])],oGet:LinhaOk(),oGet:oBrowse:Refresh(.F.)}
oGet:oBrowse:bEditCol:={ || oGet:LinhaOk()}
oGet:nMax:=nTamaCols
// oGet:bDblClick:=Precifica()		//KEXA020("P","PA4_ENVELO")  // Chama Rotina de Precificacao caso haja Duplo Clique
// oGet:bMark:=Precifica()

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(oGet:TudoOk(),oDlg:End(),nOpca:=0)},{||nOpca:=0,oDlg:End()})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Chama rotina de gravacao do Acols                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpca == 1
	Grava33(nOpcx)
Else
	GravaN()		
EndIf

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Busca33  บ Autor ณ Daniel G.Jr.       บ Data ณ  22/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta o Acols                                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Busca33()

Local nY:=0

dbSelectArea("PA3")
dbSetOrder(1) // FILIAL+GUIA
DbGotop()

IF Dbseek(xFilial("PA3")+cGuia)
	aCols := {}
	dbSelectArea("PA4")      
	dbSetOrder(1) // FILIAL+GUIA+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
	dbSeek(xFilial("PA4")+PA3->PA3_GUIA,.T.)
	Do While xFilial("PA4")+PA4->PA4_GUIA==xFilial("PA3")+cGuia .And. !EOF()
	   If !Empty(PA4->PA4_DTBAIX)
		   AADD(aCols,Array(Len(aHeader)+1))
		   nLin := Len(aCols)
		   aCols[nLin,nPosEnvelo]      	:= PA4->PA4_ENVELO
		   aCols[nLin,nPosDtreto]		  	:= PA4->PA4_DTRETO
		   aCols[nLin,nPosCodCli]			:= PA4->PA4_CODCLI
		   aCols[nLin,nPosKEXF690]			:= PA4->PA4_LOJA
		   aCols[nLin,nPosNomCli]  		:= PA4->PA4_NOMCLI
		   aCols[nLin,nPosDtbaix]			:=	 PA4->PA4_DTBAIX
		   aCols[nLin,nPosRespbx]			:=	 PA4->PA4_RESPBX
		   aCols[nLin,Len(aHeader)+1]   := .F.
	   EndIf	
		PA4->(DbSkip())
	Enddo
	//Caso nao existam envelopes baixados retorna falso            
	If Len(aCols) = 0
	   Return(.F.)
	EndIf   
	cRespon   := PA3->PA3_RESPON
	cPresta   := PA3->PA3_PRESTA
	cLoja     := PA3->PA3_LOJA
	cTransp   := PA3->PA3_TRANSP
	
	aArea     := GetArea()
	
	dbSelectArea("SA2")           
	dbSetOrder(1)
	If dbSeek(xFilial("SA2")+cPresta+cLoja)
		cNomePres := SA2->A2_NOME
	EndIf
	
	dbSelectArea("SA4")           
	dbSetOrder(1)
	If dbSeek(xFilial("SA4")+cTransp)
		cNomeTran := SA4->A4_NOME
	EndIf
	
	RestArea(aArea)
	
	M->PA4_ENVELO := aCols[1][nPosEnvelo]
Else  
   aCols := {} 
	AADD(aCols,Array(Len(aHeader)+1))
	nLin  					       	:= Len(aCols)
	aCols[nLin,nPosEnvelo]      	:= space(10)
	aCols[nLin,Len(aHeader)+1] 	:= .F.
Endif

aColsClone := aClone(aCols)

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Grava33  บ Autor ณ Daniel G.Jr.       บ Data ณ  22/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava  o aCols e reinicia                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Grava33(nOpcx)

//Local cRespon := M->cRespon
//Local cGuia   := M->cGuia
//Local cPresta := M->cPresta
//Local cLoja   := M->cLoja
//Local cTransp := M->cTransp               
Local aArea   := GetArea()
Local cCond             
Local nPos    := 0
Local nT

For nT = 1 to len(aCols)

	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosKEXF690]) .And. ;
		!aCols[nT][Len(aHeader)+1] .And. PA1->PA1_FLGSTA $ "F/O/A/U/D/T/C"

		//#DEFINE STR069 "O envelope "+aCols[nT][nPosEnvelo]+" do cliente "
		//#DEFINE STR070 " esta com a situacao "
		//#DEFINE STR071 " e nao pode ter sua baixa da guia cancelada!"
		
   	MsgAlert(OemToAnsi(STR069+aCols[nT][nPosCodCli]+"/"+aCols[nT][nPosKEXF690]+;
   				STR070+Status(PA1->PA1_FLGSTA)+CHR(13)+STR071),OemToAnsi(STR034))	
	
	Else	

		cCond := ""
		dbSelectArea("PA4")
		dbSetOrder(1) // FILIAL+GUIA+ENVELO+COD.CLIENTE+LOJ.CLIENTE
		If Dbseek(xFilial("PA4")+cGuia+aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosKEXF690]) .And. !aCols[nT][Len(aHeader)+1]
			RecLock("PA4",.F.)
			PA4->PA4_DTBAIX	:=		CtoD("")
			PA4->PA4_RESPBX	:=		""
			cCond  := "E"
			MsUnlock()
		EndIf
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Regrava condicao do envelope                           ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If !Empty(cCond)
			dbSelectArea("PA1")
			dbSetOrder(1) // FILIAL+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
			If dbSeek(xFilial("PA1")+aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosKEXF690])
				RecLock("PA1",.F.)
				PA1->PA1_FLGSTA := Iif(Empty(PA1->PA1_CLIORG),cCond,"P") // Grava flag como P qdo. envelope foi importado de terceiro
				MsUnlock()
			EndIf
	//		GrvAudito(dDataBase,aCols[nT][nPosEnvelo],cCond,cRespon,aCols[nT][nPosCodCli],aCols[nT][nPosKEXF690])
			GravaPA5(dDataBase,aCols[nT][nPosEnvelo],Iif(Empty(PA1->PA1_CLIORG),cCond,"P"),cRespon,aCols[nT][nPosCodCli],aCols[nT][nPosKEXF690],xFilial("PA5"),Time())				
		EndIf
		
	EndIf
			
Next NT

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza o Flag de Baixa                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FlagBx(xFilial(),cGuia,2)

cGuia	    := Criavar("PA3_GUIA")
cRespon   := Criavar("PA3_RESPON")
cPresta   := Criavar("PA3_PRESTA")	//"000001" 
Cloja     := Criavar("PA3_LOJA")		//"01"     
cNomePres := Space(30)
cTransp   := Criavar("PA3_TRANSP")
cNomeTran := Space(30)
aCols	    := {}
   
RestArea(aArea)

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGrvAudito บ Autor ณ Ronaldo Ricardo    บ Data ณ  01/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava alteracao da Situacao do Envelope no arquivo do 	  บฑฑ
ฑฑบ          ณ Historico do Envelope (PA5).                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function GrvAudito(cParam1,cParam2,cParam3,cParam4,cParam5,cParam6)

Local dDatAudi		:=	cParam1
Local cEnveAudi   :=	cParam2
Local cStatAudi  	:=	cParam3
Local cRespAudi  	:=	cParam4
Local cCodCliente :=	cParam5
Local cKEXF690ente :=	cParam6
Local aArea 		:=	GetArea()
 
dbSelectArea("PA5")
RecLock("PA5",.T.)
Replace PA5_FILIAL   With  xFilial("PA5")
Replace PA5_DATA    	With  dDatAudi
Replace PA5_ENVELO  	With  cEnveAudi
Replace PA5_STATUS  	With  cStatAudi
Replace PA5_RESPON  	With  cRespAudi
Replace PA5_CLIENT  	With  cCodCliente
Replace PA5_LOJA		With 	cKEXF690ente
MsUnlock()

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PesqEnv  บ Autor ณ  Kelly  Christine  บ Data ณ 11/09/2000  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Quando houver mais de um Envelope com o mesmo numero, abri-บฑฑ
ฑฑบ          ณ ra uma tela para escolha do Envelope  a  ser  incluido  na บฑฑ
ฑฑบ          ณ Guia.                              						        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function PesqEnv(cNumEnv)

//Local cNumEnv  // Numero do Envelope Ativo na Tela
Local oDlg, nOAT, cCadastro
Local nPosEnv, nPosDat, nPosCod, nPosNom, nPosLoj
Local nOpca22 	:= 0
Local bBlock   := 0
Local oQual 	:= Nil
Local aCampos 	:= {}
Local lRet		:= .F.
Local cVar 	   := ReadVar()
Private cEnvelope := cNumEnv  // Numero do Envelope Ativo na Tela

nPosEnv :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_ENVELO"})
nPosDat :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_DTRETO"})
nPosCod :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_CODCLI"})
nPosLoj :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_LOJA"})
nPosNom :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_NOMCLI"})

dbSelectArea("PA1")
dbGoTop()
dbSeek(xFilial("PA1")+cEnvelope)
While !Eof() .and. 	xFilial("PA1") == PA1->PA1_FILIAL .AND.;
							PA1->PA1_ENVELO == cEnvelope
	If PA1->PA1_FLGSTA $ "R/P"		//PA1->PA1_FLGSTA == 'R'
		AADD(aCampos,{PA1_ENVELO,PA1_CODCLI,PA1_LOJA,PA1_NOMCLI, PA1_TELCLI, PA1_DTAINC})
	Endif
	dbSkip()
End

cCadastro:= OemToAnsi(STR065)	// "Envelopes Encontrados"

DEFINE MSDIALOG oDlg TITLE cCadastro From 9,0 To 18,60 OF oMainWnd
@ .25,.9 LISTBOX oQual VAR cVar Fields HEADER OemToAnsi(STR061),OemToAnsi(STR062),OemToAnsi(STR053),OemToAnsi(STR063),OemToAnsi(STR064),OemToAnsi(STR001) SIZE 190,62 ON DBLCLICK (nOpca22 := 1,oDlg:End())  // "Envelope" / "Cod. Cliente" / "Nome" / "Telefone" / "Data"
oQual:SetArray(aCampos)
oQual:bLine := { || {aCampos[oQual:nAT][1],aCampos[oQual:nAT][2],aCampos[oQual:nAT][3],aCampos[oQual:nAT][4],aCampos[oQual:nAT][5],aCampos[oQual:nAT][6]}}

DEFINE SBUTTON FROM 5   ,200 TYPE 1 ACTION (nOpca22 := 1,oDlg:End()) 	ENABLE OF oDlg
DEFINE SBUTTON FROM 17.5,200 TYPE 2 ACTION oDlg:End() 						ENABLE OF oDlg
bBlock := { || nOat := oQual:nAT , .t. }
ACTIVATE MSDIALOG oDlg VALID Eval(bBlock)

If nOpca22 == 1
	lRet := .T.
Endif

If lRet	
	Acols[n][nPosEnv] := aCampos[nOAT][1] // Cod. Envelope
	Acols[n][nPosDat] := ddataBase         // Data Sistema
	aCols[n][nPosCod] := aCampos[nOAT][2] // Cod. Cliente
	aCols[n][nPosLoj] := aCampos[nOAT][3] // Cod. Cliente
	aCols[n][nPosNom] := aCampos[nOAT][4] // Nome Cliente
Else
	Acols[n][nPosEnv] := " "
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FlagBx   บ Autor ณ  Kelly  Christine  บ Data ณ 11/09/2000  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Quando todos os envelopes da Guia estivem baixados, grava  บฑฑ
ฑฑบ          ณ o Flag de baixa no campo PA3->FLAGBX						     บฑฑ
ฑฑบ          ณ Paramentros: 1 - Baixa                 					     บฑฑ
ฑฑบ          ณ              2 - Cancelamento de Baixa						     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FlagBx(cParam1,cParam2,cParam3)

Local cCodFilial 	:= cParam1
Local cNumeroGuia	:= cParam2                  
Local cCondicao   := cParam3
Local lBaixaTotal := .T.
Local aArea 		:= GetArea()

DbSelectArea("PA4")
DbSetOrder(1) // FILIAL+GUIA+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
DbSeek(xFilial("PA4")+cNumeroGuia)
While !Eof() .and. (xFilial("PA4") == cCodFilial .AND. PA4->PA4_GUIA == cNumeroGuia)
	If Empty(PA4->PA4_DTBAIX) // Houve Baixa Parcial
		lBaixaTotal := .F.
		Exit
	Endif
	dbSkip()
End

If	lBaixaTotal
	dbSelectArea("PA3") 
	DbSetOrder(1) 	// FILIAL+GUIA
	If DbSeek(xFilial("PA3")+cNumeroGuia)
		RecLock("PA3",.F.)
		PA3->PA3_FLAGBX  	:= "S" // Houve Baixa Total
		MsUnlock()
	Endif
ElseIf cCondicao == 2 // Houve Cancelamento de Baixa
	dbSelectArea("PA3") 
	DbSetOrder(1) 	// FILIAL+GUIA
	If DbSeek(xFilial("PA3")+cNumeroGuia)
		RecLock("PA3",.F.)
		PA3->PA3_FLAGBX  	:= " " // Houve Cancelamento Baixa Parcial
		MsUnlock()
	Endif
EndIf

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTransGuia บ Autor ณ Ronaldo Ricardo    บ Data ณ 21/09/2000  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Carrega a variavel que contem a transportadora (cTransp)   บฑฑ
ฑฑบ          ณ com o conteudo do parametro MV_TRANGIA						     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function TransGuia()

Local aArea := GetArea()

cTransp   := GetMV("MV_TRANGIA")  + Space(6-Len(GetMV("MV_TRANGIA")))

DbSelectArea("SA4")
DbSetOrder(1)
If DbSeek(xFilial("SA4") + cTransp)
	cNomeTran := SA4->A4_NOME
EndIf

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVaLin31   บ Autor ณ Daniel G.Jr.       บ Data ณ  19/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida a Tela de Inclusao de Guias de Envelopes Enviados   บฑฑ
ฑฑบ          ณ a Terceiros                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function VaLin31()

Local lVerif  	:= .T.          
Local aArea   	:= GetArea()
Local nPos    	:= 0   
Local nQtdEnv 	:= 0
Local bKeyF3 	:= SetKey( VK_F3 )
Local I, lvalida := .F.
Local lEnvelOk :=.F.
Local	nRegAtu 	:= 0

If Empty(cPresta)	.Or.Empty(cTransp)
	MsgAlert(OemToAnsi(STR048),OemToAnsi(STR034) )
					// "Codigo do Prestador ou da Transportadora nao foi informado, verifique!","Atencao!"
	Return (.F.)
EndIf
	
lValida := .F.
For I:= 1 To Len(Acols)
	If !aCols[I][Len(aHeader)+1]
		lValida:= .T.
	Endif
Next

If INCLUI .AND. lValida // nOpcx == 2
	
	If Empty(aCols[n][nPosEnvelo]) .And. !aCols[n][Len(aHeader)+1] // Se o Codigo do Envelope estiver vazio
		MsgAlert(OemToAnsi(STR038),OemToAnsi(STR034)) // 'O campo "Envelope" nao foi informado!'+CHR(13)+"Verifique e preencha o campo!","Atencao!"
		lVerif := .F.
	Else
		aCols[n][nPosDtReto]:= IIF(Empty(aCols[n][nPosDtReto]),dDataBase,aCols[n][nPosDtReto])
	Endif
	
	If !aCols[n][Len(aHeader)+1] // Se nao for deletado
		For nPos := 1 to Len(aCols)
			If nPos != n
				If !aCols[nPos][Len(aHeader)+1]
					// Codigo do Envelope e Codigo do Cliente NAO podem ser iguais
					If aCols[nPos][nPosEnvelo] == aCols[n][nPosEnvelo] .AND. aCols[nPos][nPosCodCli] == aCols[n][nPosCodCli]
						MsgAlert(OemToAnsi(STR037),OemToAnsi(STR034))	// "Este envelope ja foi informado !","Atencao!"
						// aCols[n][nPosEnvelo]    	:= SPACE(10)
						aCols[n][Len(aHeader)+1] 		:= .T. // Deleta o Registro
						lVerif := .F.
						Exit
					EndIf
				EndIf
			EndIf
		Next nPos
		

		If !Empty(aCols[n][nPosEnvelo]) // Se o Codigo do Envelope nao estiver vazio
			IF Empty(aCols[n][nPosCodCli]) // Se o Codigo do Cliente estiver vazio
				
				// Verifica se Existe mais de um Envelope com o Mesmo Numero
				dbSelectArea("PA1")
				dbSetOrder(1)	// FILIAL+ENVELO+CODCLI+LOJA
				If dbSeek(xFilial("PA1")+aCols[n][nPosEnvelo])
					nQtdEnv := 0
					nRegAtu := Recno() // Registro Atual. Somente e utilizado qdo somente 										
					DbSelectArea("PA1")
					While !Eof() .and. xFilial("PA1") == PA1->PA1_FILIAL .AND. PA1->PA1_ENVELO == aCols[n][nPosEnvelo]
						If	PA1->PA1_FLGSTA == "R" .Or. PA1->PA1_FLGSTA == "P"
							nRegAtu := Recno() // Registro Atual. Somente e utilizado qdo somente 
							nQtdEnv++          // existe um envelope valido para inclusao.
						Endif
						dbSkip()
					End
					If nQtdEnv > 1 // Caso existam mais de um Envelope com o mesmo numero
						dbSkip(-1)
						SetKey( VK_F3, Nil )
						PesqEnv(aCols[n][nPosEnvelo]) // Mostra envelopes com mesmo codigo
						SetKey( VK_F3, bKeyF3 )
					Else
						// dbSkip(-1)
                  dbGoTo(nRegAtu)
						If PA1->PA1_FLGSTA <> "R" .and. PA1->PA1_FLGSTA <> "U" .and. PA1->PA1_FLGSTA <> "P"
							MsgAlert( OemToAnsi(STR039)+PA1->PA1_FLGSTA +CHR(13)+OemToAnsi(STR040),OemToAnsi(STR034) )
							// "Este Envelope esta com a condicao = " + "Nesta condicao o envelope nao pode ser selecionado!","Atencao!"
							aCols[n][nPosCodCli]    	:= PA1->PA1_CODCLI
							aCols[n][nPosKEXF690]    	:= PA1->PA1_LOJA
							aCols[n][nPosNomCli]   	:= PA1->PA1_NOMCLI
							aCols[n][Len(aHeader)+1] 		:= .T. // Deleta o Registro
							lVerif := .F.
						Else
							aCols[n][nPosCodCli]    	:= PA1->PA1_CODCLI
							aCols[n][nPosKEXF690]    	:= PA1->PA1_LOJA
							aCols[n][nPosNomCli]   	:= PA1->PA1_NOMCLI
						Endif
					Endif
					// Valida existencia de servicos
			//		If lVerif
			//			lVerif := ValSrv()                           
			//		EndIf
				Else
					MsgAlert(OemToAnsi(STR041),OemToAnsi(STR034)) 	//	"Este envelope nao foi encontrado!"+CHR(13)+"Verifique se o nr.digitado esta correto!","Atencao!"
					lVerif := .F.
				EndIf
				dbSelectArea("PA4")
			Else
				dbSelectArea("PA1")
				dbSetOrder(1)	// FILIAL+ENVELO+CODCLI+LOJA
				If !Dbseek(xFilial("PA1")+aCols[n][nPosEnvelo]+aCols[n][nPosCodCli]+aCols[n][nPosKEXF690])
					If dbSeek(xFilial("PA1")+aCols[n][nPosEnvelo])
						nQtdEnv := 0
						nRegAtu := Recno()											
						DbSelectArea("PA1")
						While !Eof() .and. xFilial("PA1") == PA1->PA1_FILIAL .AND. PA1->PA1_ENVELO == aCols[n][nPosEnvelo]
							If	PA1->PA1_FLGSTA == "R" .Or. PA1->PA1_FLGSTA == "P"
								nRegAtu := Recno()
								nQtdEnv++
							Endif
							dbSkip()
						End
						If nQtdEnv > 1 // Caso existam mais de um Envelope com o mesmo numero
							dbSkip(-1)
							SetKey( VK_F3, Nil )
							PesqEnv(aCols[n][nPosEnvelo]) // Mostra envelopes com mesmo codigo
							SetKey( VK_F3, bKeyF3 )
						Else
							// dbSkip(-1)
							dbGoTo(nRegAtu)
							If PA1->PA1_FLGSTA <> "R" .and. PA1->PA1_FLGSTA <> "U" .and. PA1->PA1_FLGSTA <> "P"
								MsgAlert( OemToAnsi(STR039)+PA1->PA1_FLGSTA +CHR(13)+OemToAnsi(STR040),OemToAnsi(STR034) )
								// "Este Envelope esta com a condicao = " + "Nesta condicao o envelope nao pode ser selecionado!","Atencao!"
								aCols[n][nPosCodCli]    	:= PA1->PA1_CODCLI
								aCols[n][nPosKEXF690]    	:= PA1->PA1_LOJA
								aCols[n][nPosNomCli]   	:= PA1->PA1_NOMCLI
								aCols[n][Len(aHeader)+1] 		:= .T. // Deleta o Registro
								lVerif := .F.
							Else
								aCols[n][nPosCodCli]    	:= PA1->PA1_CODCLI
								aCols[n][nPosKEXF690]    	:= PA1->PA1_LOJA
								aCols[n][nPosNomCli]   	:= PA1->PA1_NOMCLI
							Endif
						Endif
						// Valida existencia de servicos
			 //			If lVerif
			 //				lVerif := ValSrv()
			 //			EndIf
					Else
						MsgAlert(OemToAnsi(STR041),OemToAnsi(STR034)) 	//	"Este envelope nao foi encontrado!"+CHR(13)+"Verifique se o nr.digitado esta correto!","Atencao!"
						lVerif := .F.
					EndIf
				EndIf
				If dbSeek(xFilial("PA1")+aCols[n][nPosEnvelo]+aCols[n][nPosCodCli]+aCols[n][nPosKEXF690])
					If lVerif
						lVerif := ValSrv()
					EndIf
				Endif
				DbSelectArea("PA4")
			EndIf
			If Empty(aCols[n][nPosDtReto])		// M->PA4_DTRETO)
				MsgAlert(OemToAnsi(STR042),OemToAnsi(STR034)) // 'O campo "Data Provavel de Retorno" nao foi informado!'+CHR(13)+"Verifique e preencha o campo!","Atencao!"
				lVerif := .F.
			EndIf
			If !Empty(aCols[n][nPosDtReto])
				If aCols[n][nPosDtReto] < DDATABASE		// M->PA4_DTRETO
					MsgAlert(OemToAnsi(STR043),OemToAnsi(STR034))	// "Data Provavel de Retorno e menor que a data base do sistema!","Atencao!"
					lVerif := .F.
				Endif
			EndIf
		EndIf
	EndIf
EndIf

oGet:oBrowse:Refresh(.F.)
RestArea(aArea)

Return(lVerif)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVaLin32   บ Autor ณ Daniel G.Jr.       บ Data ณ  19/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida a Tela de Inclusao de Guias de Envelopes Enviados   บฑฑ
ฑฑบ          ณ a Terceiros                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function VaLin32()

Local lVerif := .T.          
Local aArea  := GetArea()
Local nPos   := 0

If Len(aCols) > Len(aColsClone) .And. n>Len(aColsClone)
	MsgAlert( OemToAnsi(STR045),OemToAnsi(STR034) )
					// "Esta opcao nao permite incluir envelopes da Guia de Envio!","Atencao!"
	// aDel(aCols,n)
	// aSize(aCols,Len(aColsClone))
	aCols[n][Len(aHeader)+1] := .T.
	Return(.T.)
EndIf

If Empty(aCols[n][nPosEnvelo]).And.lVerif
   MsgAlert( OemToAnsi(STR046),OemToAnsi(STR034) )
   				// 'O campo "Envelope" nao foi informado!'+CHR(13)+"Verifique e preencha os campos!","Atencao!"
	lVerif := .F.       
Endif

If !Empty(aCols[n][nPosDtReto]).And.aCols[n][3]<DDATABASE.And.lVerif .And. !lCanBx			// M->PA4_DTBAIX                                         
  	MsgAlert( OemToAnsi(STR047),OemToAnsi(STR034)	)
  					// "Data de Baixa e menor que a data base do sistema!"+CHR(13)+"Verifique e preencha os campos!","Atencao!"
	lVerif := .F.                                                
EndIf

If Empty(aCols[n][nPosDtReto]) .And. !aCols[n][Len(aHeader)+1] 
   MsgAlert( OemToAnsi(STR059),OemToAnsi(STR034))
   		//"Nao e permitido data da baixa em branco"+CHR13+"Para cancelar pressione [DEL]","Atencao!"
   lVerif := .F.		
   aCols[n][nPosDtReto] := aColsClone[n][nPosDtReto]
EndIf

If Empty(aCols[n][nPosCodCli]).And.lVerif
	aCols[n][nPosRespBx]	:=		M->PA4_RESPBX 	:= 	Space(Len(PA4->PA4_RESPBX))
Else
	aCols[n][nPosRespBx]	:=		M->PA4_RESPBX 	:= 	Substr(CUSUARIO,7,13)
EndIf
        
RestArea(aArea)

Return(lVerif)         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValSrv()  บAutor  ณMarcos Farineli     บ Data ณ  18/10/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a existencia ou nao de servicos no envelope          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KEXA030 - Especifico KODAK EXPRESS                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValSrv()

Local lEnvelOK := .F.

If GetMV("MV_SERVCLA")=="S" // Parametro que define obrigatoriedade de digitacao de itens no envelope
	If !Empty(aCols[n][nPosEnvelo]) .and. !Empty(aCols[n][nPosCodCli]) .and. !Empty(aCols[n][nPosKEXF690])
		DbSelectArea("PA2")
		DbSetOrder(1)
		DbSeek(xFilial("PA2")+aCols[n][nPosEnvelo]+aCols[n][nPosCodCli]+aCols[n][nPosKEXF690])
		While !Eof() .and. (PA2->PA2_ENVELO == aCols[n][nPosEnvelo] .and. PA2->PA2_CLIENT == aCols[n][nPosCodCli] .and. PA2->PA2_LOJA == aCols[n][nPosKEXF690])
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial()+PA2->PA2_PRODUT)
			If SB1->B1_PROD $ ("SCR")		//SB1->B1_PROD # "P"
				lEnvelOk := .T.
			EndIf
			DbSelectArea("PA2")
			DbSkip()
		End
		If !lEnvelOk
			MsgAlert( OemToAnsi(STR066)+CHR(13)+OemToAnsi(STR040),OemToAnsi(STR034) )
			// "Este Envelope nao contem servicos!" + "Nesta condicao o envelope nao pode ser selecionado!","Atencao!"
			aCols[n][Len(aHeader)+1] 		:= .T. // Deleta o Registro
		EndIf
	Else
		lEnvelOK := .T.
	Endif
Else
	lEnvelOk := .T.	
EndIf

Return(lEnvelOK)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValSrv()  บAutor  ณMarcos Farineli     บ Data ณ  18/10/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a existencia ou nao de servicos no envelope          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KEXA030 - Especifico KODAK EXPRESS                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXVServ()

Local lEnvelOK := .F.

If GetMV("MV_SERVCLA")=="S" // Parametro que define obrigatoriedade de digitacao de itens no envelope
	If !Empty(aCols[n][nPosEnvelo]) .and. !Empty(aCols[n][nPosCodCli]) .and. !Empty(aCols[n][nPosKEXF690])
		DbSelectArea("PA2")
		DbSetOrder(1)
		DbSeek(xFilial("PA2")+aCols[n][nPosEnvelo]+aCols[n][nPosCodCli]+aCols[n][nPosKEXF690])
		While !Eof() .and. (PA2->PA2_ENVELO == aCols[n][nPosEnvelo] .and. PA2->PA2_CLIENT == aCols[n][nPosCodCli] .and. PA2->PA2_LOJA == aCols[n][nPosKEXF690])
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial()+PA2->PA2_PRODUT)
			If SB1->B1_PROD $ ("SCR")			//SB1->B1_PROD # "P"
				lEnvelOk := .T.
			EndIf
			DbSelectArea("PA2")
			DbSkip()
		End
		If !lEnvelOk
			MsgAlert( OemToAnsi(STR066)+CHR(13)+OemToAnsi(STR040),OemToAnsi(STR034) )
			// "Este Envelope nao contem servicos!" + "Nesta condicao o envelope nao pode ser selecionado!","Atencao!"
			aCols[n][Len(aHeader)+1] 		:= .T. // Deleta o Registro
		EndIf
	Else
		lEnvelOK := .T.
	Endif
Else
	lEnvelOk := .T.	
EndIf

Return(lEnvelOK)


/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณlj010ValOkณ Autor ณ Pilar S. Albaladejo   ณ Data ณ		     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณVerifica se total dos pagamentos esta correto 			     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณLOJA010													              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function TudoOKVal()

Local nErro      :=  0 
Local lRet		  := .T.
Local nDif		  := 0
Local nx 		  := 0
Local ny 		  := 0
Local nMaxArray  := 0

If Inclui
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ verifica se o ultimo elemento do array esta em branco		  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nMaxArray := Len(aCols)
	
	If Empty(aCOLS[nMaxArray][1])
		nMaxArray--
	End
	
	If nMaxArray == 0
		lRet := .T.
	EndIf

	nMaxArray := Len(aCols)
	
	For ny := 1 to nMaxArray
		If !aCols[nY][LEN(aHeader)+1]

			If Empty(aCols[nY][nPosEnvelo]+aCols[nY][nPosCodCli]+aCols[nY][nPosKEXF690])
				MsgAlert( OemToAnsi(STR038),OemToAnsi(STR034) )			
				//'O campo "Envelope" nao foi informado!'+CHR(13)+"Verifique e preencha o campo!"
				Return(.F.)				
			EndIf
					
			dbSelectArea("PA1")
			dbSetOrder(1)	// FILIAL+ENVELO+CODCLI+LOJA
   		If dbSeek(xFilial("PA1")+aCols[nY][nPosEnvelo]+aCols[nY][nPosCodCli]+aCols[nY][nPosKEXF690])
				If (PA1->PA1_FLGSTA <> "R" .and. PA1->PA1_FLGSTA <> "U" .and. PA1->PA1_FLGSTA <> "P")
					aCols[ny][Len(aHeader)+1]:= .T. // Deleta o Registro
					lRet := .F.
				Endif
			ElseIf !aCols[nY][LEN(aHeader)+1]
				MsgAlert( OemToAnsi(STR038),OemToAnsi(STR034) )			
				//'O campo "Envelope" nao foi informado!'+CHR(13)+"Verifique e preencha o campo!"
				Return(.F.)	
			Endif
		EndIf
	Next nY
	
	if !lRet
		MsgAlert( OemToAnsi(STR039)+PA1->PA1_FLGSTA +CHR(13)+OemToAnsi(STR040),OemToAnsi(STR034) )
		// "Este Envelope esta com a condicao = " + "Nesta condicao o envelope nao pode ser selecionado!","Atencao!"
	Endif
EndIf


Return lRet
/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณGravaE    ณ Autor ณ Ronaldo					  ณ Data ณ 06.03.03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณPara gravar somente um status "E" ao sair da baixa da guia  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณLOJA010													              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function GravaE()

Local _nI

For _nI := 1 to Len(aCols)

	If !aCols[_nI][LEN(aHeader)+1]
	
		DbSelectArea("PA5")
		DbSetOrder(1)
		If DbSeek(xFilial("PA5")+aCols[_nI][nPosEnvelo]+aCols[_nI][nPosCodCli]+aCols[_nI][nPosKEXF690])

			While !PA5->(Eof()) .And. PA5->PA5_FILIAL == xFilial("PA5") .And. ;
					PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA == aCols[_nI][nPosEnvelo]+aCols[_nI][nPosCodCli]+aCols[_nI][nPosKEXF690] //.And. !BOF()
      
				DbSelectArea("PA5")
				DbSkip()
						
			End
			
      EndIf
      
      DbSkip(-1)
      
   	If PA5->PA5_STATUS # "E"
   		DbSelectArea("PA1")
   		DbSetOrder(1)
   		If DbSeek(xFilial("PA1")+aCols[_nI][nPosEnvelo]+aCols[_nI][nPosCodCli]+aCols[_nI][nPosKEXF690])
   			RecLock("PA1",.F.)
   			PA1->PA1_FLGSTA := "E"
   			MsUnlock()
   		EndIf
			GravaPA5(dDataBase,aCols[_nI][nPosEnvelo],"E",cRespon,aCols[_nI][nPosCodCli],aCols[_nI][nPosKEXF690],xFilial("PA5"),Time())			
   	EndIf
   
	Endif

Next _nI

Return
/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณGravaN    ณ Autor ณ Ronaldo					  ณ Data ณ 06.03.03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณPara gravar somente um status "N" ao sair da baixa da guia  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณLOJA010													              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function GravaN()

Local _nI

For _nI := 1 to Len(aCols)
	
	DbSelectArea("PA5")
	DbSetOrder(1)
	If DbSeek(xFilial("PA5")+aCols[_nI][nPosEnvelo]+aCols[_nI][nPosCodCli]+aCols[_nI][nPosKEXF690])
		
		While !PA5->(Eof()) .And. PA5->PA5_FILIAL == xFilial("PA5") .And. ;
			PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA == aCols[_nI][nPosEnvelo]+aCols[_nI][nPosCodCli]+aCols[_nI][nPosKEXF690] //.And. !BOF()
			
			DbSelectArea("PA5")
			DbSkip()
			
		End
		
	EndIf
	
	DbSkip(-1)
	
	If PA5->PA5_STATUS # "N"
		DbSelectArea("PA1")
		DbSetOrder(1)
		If DbSeek(xFilial("PA1")+aCols[_nI][nPosEnvelo]+aCols[_nI][nPosCodCli]+aCols[_nI][nPosKEXF690])
			RecLock("PA1",.F.)
			PA1->PA1_FLGSTA := "N"
			MsUnlock()
		EndIf
		GravaPA5(dDataBase,aCols[_nI][nPosEnvelo],"N",cRespon,aCols[_nI][nPosCodCli],aCols[_nI][nPosKEXF690],xFilial("PA5"),Time())
	EndIf
	
Next _nI

Return