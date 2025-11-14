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

User Function UPDSA1()

Private _aArea   := SX6->(GetArea())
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

IF MSGYESNO("Confirma o processamento para alteração dos paramentros conforme padrão Eficaz [Sim=Total/Não=Novos]", "Atençao")
	If nOpca == 1
		oProcess := MsNewProcess():New({|lEnd| RunCont()},"Importa Clientes ")
		oProcess:Activate()
	EndIf
Else
	If nOpca == 2
		oProcess := MsNewProcess():New({|lEnd| RunCont()},"Importa Clientes ")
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
	
	//DbSelectArea("SA1")
	//DbSetOrder(1)
	//Dbseek(xFilial("SB1")+AllTrim(_aLinha[2]))
	
	If ! Eof()

		PUTMV(_aLinha[1],_aLinha[2])

	EndIf
	
	FT_FSKIP()
	oProcess:IncRegua1("Processando Parametros" )
	
EndDo

FT_FUSE(cNomeArq)
RestArea(_aArea)

Return Nil
