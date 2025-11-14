#INCLUDE "RWMAKE.ch"
#INCLUDE "KEXR560.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXR560  บ Autor ณ Ronaldo Ricardo    บ Data ณ  15/01/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio de Envelopes Gerados - Captados/Pendentes.       บฑฑ
ฑฑบ          ณ Imprime os Envelopes que foram gerados no PC3 e em qual	  บฑฑ
ฑฑบ          ณ situacao estes Envelopes se encontram.							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Kodak                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXR560()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local aRegs          := {} 
Local cDesc1         := OemToAnsi(STR0001)	//"Este Programa emitira um relatorio dos Envelopes"
Local cDesc2         := OemToAnsi(STR0002)	//"Gerados no PC3, listando sua situacao"
Local cDesc3         := OemToAnsi(STR0003)	//"de acordo com parametros dados pelo usuario."
Local cPict          := ""
Local titulo         := OemToAnsi(STR0004)	//"Envelopes Gerados"
Private cString
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private tamanho      := "G"
Private nomeprog     := "KEXR560" 
Private nTipo        := 15
Private aOrdem       := {}   
Private aReturn      := {STR0005, 1,STR0006, 1, 2, 1, "",1 }		//"Zebrado", 1,"Administracao", 1, 2, 1, "",1 
Private nLastKey     := 0
Private cPerg        := "KEX560"
Private wnrel        := "KEXR560" 
Private cString 		:= "PC3"
Private m_pag        := 01
Private nLin         := 220
Private _aAlias		:=	 GetArea()			//	Armazena o Alias Ativo
Private cArqTRB

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as Perguntas Selecionadas                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AADD(aRegs,{cPerg,"01",STR0007,STR0007,STR0007,"MV_CH1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})  
AADD(aRegs,{cPerg,"02",STR0008,STR0008,STR0008,"MV_CH2","C",02,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})	
AADD(aRegs,{cPerg,"03",STR0009,STR0009,STR0009,"MV_CH3","C",10,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","PA1",""})	
AADD(aRegs,{cPerg,"04",STR0010,STR0010,STR0010,"MV_CH4","C",10,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","PA1",""})	
AADD(aRegs,{cPerg,"05",STR0011,STR0011,STR0011,"MV_CH5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})	
AADD(aRegs,{cPerg,"06",STR0012,STR0012,STR0012,"MV_CH6","C",02,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})	
AADD(aRegs,{cPerg,"07",STR0013,STR0013,STR0013,"MV_CH7","C",06,0,0,"G","(mv_par07>=mv_par05)","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})	
AADD(aRegs,{cPerg,"08",STR0014,STR0014,STR0014,"MV_CH8","C",02,0,0,"G","(mv_par08>=mv_par06)","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})	
AADD(aRegs,{cPerg,"09",STR0015,STR0015,STR0015,"MV_CH9","N",01,0,0,"C","NaoVazio","mv_par09","Pendente","Pendente","Pendente","","","Gerados","Gerados","Gerados","","","Ambos","Ambos","Ambos","","","","","","","","","","","","",""})	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณmv_par01        - Filial   de        ?ณ
//ณmv_par02        - Filial   ate       ?ณ
//ณmv_par03        - Do Envelope        ?ณ
//ณmv_par04        - Ate o Envelope     ?ณ
//ณmv_par05        - Do Cliente         ?ณ
//ณmv_par06        - Da Loja            ?ณ
//ณmv_par07        - Ate o Cliente      ?ณ
//ณmv_par08        - Ate a Loja         ?ณ
//ณmv_par09        - Tipo               ?ณ  //Pendente,Gerado,Ambos
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

ValidPerg(aRegs,cPerg)

Pergunte(cPerg,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,,.T.,Tamanho,,.T.)

If nLastKey == 27
   RestArea(_aAlias)
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   RestArea(_aAlias)
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. CriaTRBK56 monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Processa({|| CriaTRBK56() },OemToAnsi(STR0016)) //"Criando Arquivo Temporario... Aguarde..."

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RunReport monta janela com a regua de processamento.  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RptStatus({|| RunReport() },Titulo)

RestArea(_aAlias)	// Retorna o Alias Ativo

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณCriaTRBK56บ Autor ณ Kelly Christine    บ Data ณ  16/12/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Cria Arquivo Temporario com os Dados a Serem Impressos.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function CriaTRBK56()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis Locais                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local aCampos 	:= {}	
Local cStatus

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Arquivo Temporario                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aTam:=TamSX3("PC3_FILIAL");AADD(aCampos,{"TRB_FILIAL"	,"C",aTam[1],aTam[2]}) // Filial
aTam:=TamSX3("PC3_ENVELO");AADD(aCampos,{"TRB_ENVELO" ,"C",aTam[1],aTam[2]}) // Envelope
aTam:=TamSX3("PC3_CODCLI");AADD(aCampos,{"TRB_CODCLI" ,"C",aTam[1],aTam[2]}) // Cod. do Cliente
aTam:=TamSX3("PC3_LOJA")  ;AADD(aCampos,{"TRB_LOJA"   ,"C",aTam[1],aTam[2]}) // Loja do Cliente
aTam:=TamSX3("PA1_NOMCLI");AADD(aCampos,{"TRB_NOMCLI" ,"C",aTam[1],aTam[2]}) // Nome do Cliente
aTam:=TamSX3("PC6_DESCRI");AADD(aCampos,{"TRB_DESCRI"	,"C",aTam[1],aTam[2]}) // Situacao

cArqTRB	:= CriaTrab(aCampos)  

dbUseArea(.T.,,cArqTrb,"TRB", If(.F. .OR. .F., !.F., NIL),.F.)

dbSelectArea("PC3")
dbSetOrder(1) // FILIAL + ENVELOPE + CLIENTE + LOJA
ProcRegua(RecCount())
dbGoTop()

Set SoftSeek on
dbSeek(mv_par01)
Set SoftSeek off

While	!Eof() .and. PC3->PC3_FILIAL <= mv_par02

	IncProc()
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Filtra Parametros                                                   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If	(PC3->PC3_ENVELO  < mv_par03 .OR. PC3->PC3_ENVELO  > mv_par04) 	.OR.;
	   (PC3->PC3_CODCLI+PC3->PC3_LOJA 	< mv_par05+mv_par06 .OR. ;
	    PC3->PC3_CODCLI+PC3->PC3_LOJA 	> mv_par07+mv_par08)
		dbSelectArea("PC3")	   
		dbSkip()
		Loop
	Endif

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Posiciona arquivos					                                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(PC3->PC3_FILIAL+PC3->PC3_ENVELO+PC3->PC3_CODCLI+PC3->PC3_LOJA)
		cStatus   := "G"      //Gerado
		DbSelectArea("PC6")
		DbSetOrder(1)
		DbSeek(xFilial("PC6")+PA1->PA1_FLGSTA)
	Else
		cStatus	 := "P"	//Pendente
	EndIf
	
	If mv_par09 == 1	//Pendentes
	   If cStatus <> "P"
			dbSelectArea("PC3")	   
	   	dbSkip()
	   	Loop
	   EndIf
	ElseIf mv_par09 == 2	//Gerados
		If cStatus <> "G"
			dbSelectArea("PC3")		
			DbSkip()
			Loop
		EndIf
	EndIf	

   DbSelectArea("SA1")
   DbSetOrder(1)
   DbSeek(xFilial("SA1")+PC3->PC3_CODCLI+PC3->PC3_LOJA)
   
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava Dados no Arquivo Temporario                                   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If RecLock("TRB",.T.)
   	TRB->TRB_FILIAL	:=	PC3->PC3_FILIAL
	   TRB->TRB_ENVELO	:=	PC3->PC3_ENVELO
	   TRB->TRB_CODCLI	:=	PC3->PC3_CODCLI
	   TRB->TRB_LOJA		:=	PC3->PC3_LOJA
		TRB->TRB_NOMCLI	:=	SA1->A1_NOME
	   TRB->TRB_DESCRI	:=	IIF(cStatus=="P",OemToAnsi(STR0017),PC6->PC6_DESCRI)	//"PENDENTE"
	   MsUnlock()
   Endif	   
	
	dbSelectArea("PC3")
	dbSkip()
End	
	
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRunReport บ Autor ณ Kelly Christine    บ Data ณ  16/12/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function RunReport()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis Locais                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local cCabec1     := ""
Local cCabec2     := ""
Local ctitulo  	:= OemToAnsi(STR0004) //"Envelopes Gerados"
Local	cOrdem
Private cCodCli, cLoja, cFilAtu, cNomCli
Private nContEnv  := 0, nContFil := 0, nContGer := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica Cabecalhos, de Acordo com a Quebra Selecionada             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//                                                                                                    1
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//FILIAL  ENVELOPE   CLIENTE  LOJA               NOME                            SITUACAO
//  XX   XXXXXXXXXX  XXXXXX    XX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   XXXXXXXXXXXXXXXXXXXX
cCabec1 := STR0018	//"FILIAL  ENVELOPE   CLIENTE  LOJA               NOME                            SITUACAO"
cCabec2 := STR0019	//"  "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Ordem do Relatorio conforme a Selecao                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cOrdem   := "TRB_FILIAL+TRB_CODCLI+TRB_LOJA+TRB_ENVELO"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Indice, de Acordo com a Ordem Acima Escolhida                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cIndex	:= CriaTrab(NIL,.F.)
IndRegua("TRB",cIndex,cOrdem,,,OemToAnsi(STR0020))	//"Aguarde... Reunindo Informacoes..."

dbSelectArea("TRB")
SetRegua(RecCount())
dbGoTop()

If	RecCount()	==	0
	MsgInfo(OemToAnsi(STR0021))	//"Nao existem Dados para os Parametros Selecionados. Verifique."
	SET DEVICE TO SCREEN

	TRB->(DbCloseArea())	// Fecha Arquivo de Trabalho
   Ferase(cIndex+OrdBagExt())
   Ferase(cArqTRB)      
   
   RestArea(_aAlias)
	
	Return
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicia Processo de Impressao                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cCodCli := TRB->TRB_CODCLI
cLoja   := TRB->TRB_LOJA
cFilAtu := TRB->TRB_FILIAL

While !EOF()

	IncRegua()
	
   If lAbortPrint
      @nLin,00 PSAY OemToAnsi(STR0022)		//"*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   If nLin > 55 
  	   If m_pag <> 1
  	  		Roda(0,"",Tamanho)
  	   Endif
      Cabec(cTitulo,cCabec1,cCabec2,NomeProg,Tamanho,nTipo)
      nLin := PROW() + 1		//8
   Endif
   
	If TRB->TRB_FILIAL <> cFilAtu
		QuebraCli()
		cCodCli	:=	TRB->TRB_CODCLI
		cLoja 	:=	TRB->TRB_LOJA
	   cNomCli  :=TRB->TRB_NOMCLI
		QuebraFil()
	Endif

   If TRB->TRB_CODCLI + TRB->TRB_LOJA <> cCodCli + cLoja
      QuebraCli()
   EndIf

	@ nLin,002 			PSAY TRB->TRB_FILIAL
	@ nLin,pCol()+3	PSAY TRB->TRB_ENVELO
	@ nlin,pCol()+2	PSAY TRB->TRB_CODCLI
	@ nLin,pCol()+4	PSAY TRB->TRB_LOJA
	@ nLin,pCol()+3	PSAY TRB->TRB_NOMCLI
	@ nLin,pCol()+3	PSAY TRB->TRB_DESCRI
	
	nContEnv := nContEnv + 1
	nContFil := nContFil + 1
	nContGer := nContGer + 1
	nLin := nLin + 1 

	cFilAtu	:= TRB->TRB_FILIAL
	cCodCli	:=	TRB->TRB_CODCLI
	cLoja 	:=	TRB->TRB_LOJA
   cNomCli  :=TRB->TRB_NOMCLI
   
   dbSkip() 

End

QuebraCli()

QuebraFil()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Total Geral de Envelopes											            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nLin := nLin + 1
@ nLin,000 PSAY "Total Geral de Envelopes "  //include
@ nLin,087 PSAY Transform(nContGer,"@E 999,999") + " Envelopes"		//include

Roda(0,"",Tamanho)

SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

TRB->(DbCloseArea())	// Fecha Arquivo de Trabalho
Ferase(cIndex+OrdBagExt())
Ferase(cArqTRB)

MS_FLUSH()
   
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณQuebraCli บ Autor ณ Ronaldo Ricardo    บ Data ณ  19/01/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Imprime quebra por cliente.								        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Kodak                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function QuebraCli()

nLin := nLin + 1
@ nLin,000 PSAY "Total de Envelopes do Cliente "+cCodCli+"/"+cLoja+" - "+cNomCli          //include
@ nLin,087 PSAY Transform(nContEnv,"@E 999,999") + " Envelopes"		//include
nLin := nLin + 2
nContEnv := 0

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณQuebraFil บ Autor ณ Ronaldo Ricardo    บ Data ณ  19/01/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Imprime quebra por filial.									        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Kodak                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function QuebraFil()

nLin := nLin + 1
@ nLin,000 PSAY "Total de Envelopes da Filial "+cFilAtu  //include
@ nLin,087 PSAY Transform(nContFil,"@E 999,999") + " Envelopes"		//include
nLin := nLin + 3
nContFil := 0

Return