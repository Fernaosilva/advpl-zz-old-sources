#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CRWCB0   ³ Autor ³ Adriano Marion        ³ Data ³ 24/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Saldos a Distribuir por Etiqueta              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Adriano       ³15/04/02³Ajuste para emissao do relatorio apatir do    ³±±
±±³               ³        ³arquivo CB0XXX                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CRWCB0()

SetPrvt("CSTRING,WNREL,CDESC,TAMANHO,ARETURN,CPERG")
SetPrvt("NLASTKEY,NOMEPROG,M_PAG,NTIPO,LI,CABEC1")
SetPrvt("CABEC2,CCRWTURNO,TITULO,ALISTA,CCRWHORA,CCRWETIQ")
SetPrvt("CCRWSEQ,I,")


CountDel	:=0
Count		:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Ambientais                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01             // Data de                              ³
//³ mv_par02             // Data ate                             ³
//³ mv_par03             // Produto de                           ³
//³ mv_par04             // Produto ate                          ³
//³ mv_par05             // Almox.  de                           ³
//³ mv_par06             // Almox.  ate                          ³
//³ mv_par07             // Turno de                             ³
//³ mv_par08             // Turno ate                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString  := "SDA"
wnrel    := "CRWCB0"
cDesc    := "Este programa ira imprimir o Relatorio de Etiq.Impressas X Producao."
tamanho  := "M"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1,.T.}
cPerg    :="CRWSDA    "
nLastKey := 0
nomeprog := "CRWCB0"
m_pag    := 1
nTipo    := 0
Li       := 61
cabec1   := "   Produto                   Descricao               Num.Seq  AL   Data   Hora  Etiqueta  Ordem Producao Turno Linha Sequencial"
cabec2   := ""
cCRWTurno := ""

//           123456789  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   XXXXXX  XX XX/XX/XX XX:XX  XXXXXX   XXXXXXXXXXXXXX   X     X   XXXXXXXXXX
//                    1         2         3         4         5          6         7         8         9        10        11        12        13        14        15        16        17
//           123456789012345678901234567890123456789012345678901234567889012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

// Verifica as perguntas selecionadas
pergunte("CRWSDA",.F.)

// Envia controle para a funcao SETPRINT
titulo   := "Relatorio de Etiquetas Impressas X Producao"
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc,"","",.F.)

If nLastKey == 27
	Set Filter To
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
Endif

nTipo  := IIF(aReturn[4]==1,15,18)

li     := 80
m_pag  := 1

dbSelectArea("CB0")
dbOrderNickname("CB0DTNASC")
DbSeek(xFilial("CB0") + DTOS(mv_par01),.T.)

aLISTA:={}

_cFilial := CB0->CB0_FILIAL
Do While !Eof() .AND. CB0->CB0_FILIAL = _cFilial  //Do While !Eof()
	
	If CB0->CB0_DTNASC < mv_par01 .or. CB0->CB0_DTNASC > mv_par02
		dbSelectArea("CB0")
		DbSkip()
		Loop
	Endif
	
	If CB0->CB0_CODPRO < mv_par03 .or. CB0->CB0_CODPRO > mv_par04
		dbSelectArea("CB0")
		DbSkip()
		Loop
	Endif
	
	If CB0->CB0_LOCAL < mv_par05 .or. CB0->CB0_LOCAL > mv_par06
		dbSelectArea("CB0")
		DbSkip()
		Loop
	Endif
	
	If !EMPTY(CB0_LOCALI)
		dbSelectArea("CB0")
		DbSkip()
		Loop
	Endif
	
	If CB0->CB0_LOCAL = "25"
		dbSelectArea("CB0")
		DbSkip()
		Loop
	Endif
	
	// Trata somente etq que nao existem no SD3
	DbSelectArea("SD3")
	DbOrderNickName("D3ETIQ")
	If DbSeek(xFilial("SD3") + ALLTRIM(CB0->CB0_CODETI))
		CountDel	:=0
		Count		:=0
		
		If   D3_CF!="PR0"
			dbSelectArea("CB0")
			DbSkip()
			Loop
		Endif
		
		dbSelectArea("SD3")
		Do While !EOF() .and. D3_ETIQ == alltrim(CB0->CB0_CODETI)
			If D3_TM == '001' .AND.  !EMPTY(CB0->CB0_LOCALI)
				Count++
			Endif
			
			If D3_TM == '999'
				CountDel++
			Endif
			
			DbSkip()
		Enddo
		
		If   Count > CountDel
			dbSelectArea("CB0")
			DbSkip()
			Loop
		Endif
		
	Endif
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1") + CB0->CB0_CODPRO)
	
	cCRWTurno := CB0->CB0_CTURNO
	
	If cCRWTurno >= mv_par07 .and. cCRWTurno <= mv_par08

		AADD(aLISTA,{CB0->CB0_CODPRO,SB1->B1_DESC,CB0->CB0_NUMSEQ,CB0->CB0_LOCAL,CB0->CB0_DTNASC,CB0->CB0_CRWHora,CB0->CB0_CODETI,CB0->CB0_OP,CB0->CB0_CTURNO,CB0->CB0_CLINHA,CB0->CB0_CRWSEQ})

	Endif
	
	cCRWHora  := ""
	cCRWEtiq  := ""
	cCRWSeq   := ""
	cCRWTurno := ""
	
	dbSelectArea("CB0")
	DbSkip()
	
Enddo

aLISTA := ASORT( aLISTA,,, { |x,y| x[11] < y[11] } )

For I := 1 to Len(aLISTA)
	
	If Li > 60
		titulo := "Relatorio de Etiquetas Impressas X Producao"
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Endif
	
	@Li,001 PSAY SUBSTR(aLISTA[I,1],1,9)
	@Li,012 PSAY SUBSTR(aLISTA[I,2],1,40)
	@Li,055 PSAY SUBSTR(aLISTA[I,3],1,6)
	@Li,062 PSAY aLISTA[I,4]
	@Li,065 PSAY aLISTA[I,5]
	@Li,074 PSAY aLISTA[I,6]
	@Li,081 PSAY SUBSTR(aLISTA[I,7],1,6)
	@Li,090 PSAY aLISTA[I,8]
	@Li,107 PSAY aLISTA[I,9]
	@Li,113 PSAY aLISTA[I,10]
	@Li,117 PSAY aLISTA[I,11]
	
	Li := Li + 1
	
Next

set device to screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return()