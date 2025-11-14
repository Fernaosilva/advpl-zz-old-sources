#INCLUDE "Protheus.ch"
#INCLUDE "TopConn.ch"
#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDSB1    ºAutor  ³Marcelo Sanches     º Data ³  11/10/2017 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualizacao do cadastro de Produtos a partir de uma planilhaº±±
±±º          ³gerada pelo departamento fiscal em formato CSV              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Biosat                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDSB1()

Private _aArea   := GetArea()
Private cNomeArq := ""
Private oProcess
Private _aLinha  := {}
Private nOpca	 := 0
Private cNomeArq
Private cType
Private cGetFile

//cType := OemToAnsi("Arquivos CSV ") + "(*.CSV) |*.csv|"
cType := OemToAnsi("Arquivos CSV ") + "(*.CSV) |*.csv|"


cNomeArq := cGetFile('*.csv', 'Selecione o Arquivo ', 1,'C:\', .T.,GETF_LOCALHARD,.T.,.T.)


If File(cNomeArq)
	nOpca := 1
EndIf

IF MSGYESNO("Confirma o processamento para acerto do campo DA1->DA1_XSUBGP? [Sim=Total/Não=Novos]", "Atençao")
	If nOpca == 1
		oProcess := MsNewProcess():New({|lEnd| RunCont()},"Acerta Sub-Grupo Tabela de Preços-Total ")
		oProcess:Activate()
	EndIf
Else
	If nOpca == 1
		oProcess := MsNewProcess():New({|lEnd| RunCont()},"Acerta Sub-Grupo Tabela de Preços-Novos ")
		oProcess:Activate()
	EndIf
EndIf

MSGINFO ("Processado com Sucesso !")
Return


Static Function RunCont()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se arquivo existe										    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHdl := FT_FUSE(cNomeArq)
If nHdl == -1
	MsgAlert("O Arquivo de Nome "+cNomeArq+" nao pode ser Aberto! Verifique os Parâmetros.","Atenção!")
	Return
Endif

FT_FGOTOP()

oProcess:SetRegua1(FT_FLASTREC())

While !FT_FEOF()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava os campos obtendo os valores da linha lida do arquivo texto.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cBuffer := FT_FREADLN()
	_aLinha := separa(cBuffer,";")
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	//Dbseek(xFilial("SB1")+AllTrim(_aLinha[2]))
	
	If ! Eof()
		RecLock("SB1",.T.)
		SB1->B1_COD 	:= SUBSTR(_aLinha[1],2,9)
		SB1->B1_XCODALT	:= _aLinha[2]
		SB1->B1_DESC 	:= _aLinha[3]
		SB1->B1_UM		:= _aLinha[4]           	
		SB1->B1_POSIPI	:= _aLinha[5]
		SB1->B1_TIPO	:= _aLinha[6]
		SB1->B1_XANVISA	:= _aLinha[7] 
		SB1->B1_XDTANVI	:= CTOD(_aLinha[8])	
		
		MsUnLock()
	EndIf
	
	FT_FSKIP()
	oProcess:IncRegua1("Processando Cadastro Produtos" )
	
EndDo

FT_FUSE(cNomeArq)
RestArea(_aArea)

Return Nil
