#include "rwmake.ch"
#include "kexr150.ch"

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXR150  |Autor  TI1469 - Paulo Felix | Data    09/AGO/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Relatorio de Batimento de Caixa                            |
+----------+------------------------------------------------------------|
|Funcao    | Emitir um relatorio que faca a critica dos valores informa-|
|          | dos e calculados no fechamento do caixa.                   |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       : TI1469 - PAULO FELIX           Data Solicit: 20/09/2000  |
|Solicitante : ANDERSON GUSMON                                          |
|Alteracoes  : ADAPTACAO DO RELATORIO PARA SIGA 5.08                    |
|                                                                       |
|Autor       : TI1122 - MARCOS FARINELI       Data Solicit: 25/10/2000  |
|Solicitante : ANDERSON GUSMON                                          |
|Alteracoes  : INCLUSAO DE EXPRESSAO DE FILTRO NO RELATORIO (SETPRINT,  |
|              SETDEFAULT), NA TABELA PB6                               |
|                                                                       |
|Autor       : TI1122 - MARCOS FARINELI       Data Solicit: 15/01/2001  |
|Solicitante : LEANDRO DE GASPARI                                       |
|Alteracoes  : ACERTO NAS FUNCIONALIDADES, VISANDO EXIBICAO CORRETA DE  |
|              MOVIMENTACOES DE SANGRIA E CONTA CORRENTE                |
|                                                                       |
|Autor       : Kelly Christine                Data Solicit: 19/04/2001  |
|Solicitante : LEANDRO DE GASPARI                                       |
|Alteracoes  : Inclusao do Tratamento para Totalizacao e Quebra, consi- |
|              derando o campo PB6->PB6_MOEDA.                          |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXR150()

//+--------------------------------------------------------------+
//| Parametros do programa                                       |
//| "Caixa              ?"			"MV_PAR01"                      |
//| "Data-Base          ?"			"MV_PAR02"                      |
//+--------------------------------------------------------------+
PRIVATE ctitulo  := STR001
PRIVATE cDesc1   := STR002
PRIVATE cDesc2   := STR003
PRIVATE cDesc3   := ""    
PRIVATE aReturn  := {STR004, 1,STR005, 2, 2, 1, "", 1}
PRIVATE nomeprog := "KEXR150"
PRIVATE cPerg    := "KEX150"
PRIVATE nLastKey := 0
PRIVATE lContinua:= .T.
PRIVATE lEnd     := .F.
PRIVATE m_pag    := 1
PRIVATE cwnrel   := "KEXR150"
PRIVATE li       := 70
PRIVATE limite   := 80
PRIVATE cString  := "PB6"

//+------------------------------------------+
//| Verifica as perguntas selecionadas       |
//+------------------------------------------+
CriaPerg()

Pergunte(cPerg,.F.)               // Pergunta no SX1

//+--------------------------------------------------------------+
//| Envia controle para a funcao SETPRINT                        |
//+--------------------------------------------------------------+
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F., , ,"P", , )

If nLastKey == 27
   Return
Endif

//+--------------------------------------------------------------+
//| Verifica Posicao do Formulario na Impressora                 |
//+--------------------------------------------------------------+
SetDefault(aReturn,cString)

If nLastKey == 27
   Return(Nil)
Endif

RptStatus({|| RodaRel()})

Return(Nil)
/*
+----------+----------+----------------------------+--------------------+
|Programa  | RODAREL  |Autor  TI1469 - Paulo Felix | Data    01/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Log de manutencao em arquivos                              |
+----------+------------------------------------------------------------|
|Funcao    | Selecionar o relatorio e direcionar a impressao            |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION RodaRel()

LOCAL   nTipo, nTotalI, nTotalC, nTotalD, lDP, cMoedaAtu
PRIVATE nLin

//Se nao vier do assistente posiciona no SA6
If FunName() # "KEXAA30"
	DbSelectArea("SA6")
	DbSetOrder(1)
	DbSeek(xFilial("SA6")+mv_par01)		
EndIf

//Busca a moeda do caixa no SA6
If cPaisLoc == "BRA"
	//Se estiver em branco no SA6 considera a moeda "01"
	cMoedaAtu := IIF(Empty(SA6->A6_MOEDA),"01",StrZero(SA6->A6_MOEDA,2))
Else
	cMoedaAtu := STRZERO(SA6->A6_MOEDA,2)
EndIf

dbSelectArea("PB6")
dbSetOrder(2)	//	FILIAL+COD+DTFECH+MOEDA+FORMA
dbGoTop()

IF !dbSeek(xFilial("PB6")+MV_PAR01+DTOS(MV_PAR02)+cMoedaAtu)
   MSGBOX(STR006, STR007, "ALERT")
   RETURN()
ENDIF

While !Eof() .and. PB6->PB6_FILIAL == xFilial("PB6") .and. PB6->PB6_COD == mv_par01 .and.;
              DTOS(PB6->PB6_DTFECH) == DTOS(mv_par02) .and. ;
              IIF(FunName()#"KEXAA30",.T.,PB6->PB6_MOEDA == cMoedaAtu)
  
	nTipo:= IF(aReturn[4]==1,15,18)
	cabec(cTitulo,"*" ," " ,Nomeprog,"P",nTipo)

	nLin    	:= PROW() + 1	//10
	nTotalI 	:= 0
	nTotalC 	:= 0
	nTotalD 	:= 0
	cSimb		:=	GetMv("MV_MOEDA"+Right(cMoedaAtu,1))
	lDP     	:= .F.

	@ nLin, 000 PSAY PADC(STR011,80)
	nLin++;	nLin++   
	@ nLin, 000 PSAY PADC(STR020+MV_PAR01+ " / " + cSimb + " - "+ALLTRIM(NomeCaixa(mv_par01)),80)
	nLin++;	nLin++   
   @ nLin, 000 PSAY PADC(STR025+DTOC(mv_par02),80)
   nLin++;	nLin++   

	@ nLin, 025 PSAY STR017  // -- REGISTRADO --
	@ nLin, 044 PSAY STR018  // INFORMADO
	@ nLin, 063 PSAY STR019  // DIFERENCA
	nLin++;	nLin++   

	While !Eof() .And. PB6->PB6_FILIAL == xFilial("PB6") .and. PB6->PB6_COD == mv_par01 .and.;
              DTOS(PB6->PB6_DTFECH) == DTOS(mv_par02).and. PB6->PB6_MOEDA == cMoedaAtu
   
		//IF "DP" $ PB6->PB6_FORMA       // 16.01.2001 - Farineli - Incluida esta modificacao para nao exibir movimentacoes de 
		//	DbSkip()                    //                          conta corrente juntamente com o restante das movimentacoes
		//	lDP := .T.
		//	Loop
		//ENDIF
	  
	   @ nLin, 000 PSAY PB6->PB6_NFORMA           PICTURE "@!"
      @ nLin, 025 PSAY PB6->PB6_VAPURA           PICTURE PesqPict("PB6","PB6_VAPURA",15) 
      @ nLin, 044 PSAY PB6->PB6_VDIGIT           PICTURE PesqPict("PB6","PB6_VAPURA",15) 
      @ nLin, 063 PSAY (PB6->PB6_VAPURA - PB6->PB6_VDIGIT) PICTURE  PesqPict("PB6","PB6_VAPURA",15) 
	   nLin++;	nLin++   

	   nTotalI += PB6->PB6_VDIGIT
	   nTotalC += PB6->PB6_VAPURA
	   dbSkip()
   
	END

    @ nLin, 025 PSAY "----------------"
    @ nLin, 044 PSAY "----------------"
    @ nLin, 063 PSAY "----------------"
	nLin++

	nTotalD := (nTotalI - nTotalC) *(-1)

	// TOTAL
	@ nLin, 000 PSAY STR021
    @ nLin, 025 PSAY nTotalC       PICTURE PesqPict("PB6","PB6_VAPURA",15)
    @ nLin, 044 PSAY nTotalI       PICTURE PesqPict("PB6","PB6_VAPURA",15)
    @ nLin, 063 PSAY (nTotalD)    PICTURE PesqPict("PB6","PB6_VAPURA",15)
    
	//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
	//쿔ncluido novo loop no PB6 para impressao de conta corrente�
	//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸

	/*
	If lDP
		nLin := nLin+4
		@ nLin, 000 PSAY PADC(STR024,80)
		nLin++;	nLin++

		@ nLin, 025 PSAY STR017  // REGISTRADO
		@ nLin, 044 PSAY STR018  // INFORMADO
		@ nLin, 063 PSAY STR019  // DIFERENCA
		nLin++;	nLin++   


	
		// Aproveitando as variaveis ja usadas
		nTotalI := 0
		nTotalC := 0
		nTotalD := 0
	   
		dbSelectArea("PB6")
		dbSetOrder(2)	//	FILIAL+COD+DTFECH+MOEDA+FORMA
		dbGoTop()
		dbSeek(xFilial("PB6")+MV_PAR01+DTOS(MV_PAR02))
	
		WHILE !EOF() .and. PB6->PB6_FILIAL  == xFilial("PB6") .and. PB6->PB6_COD   == mv_par01 .and.;
							DTOS(PB6->PB6_DTFECH) == DTOS(mv_par02) .and. PB6->PB6_MOEDA == cMoedaAtu
			IF "DP" $ PB6->PB6_FORMA         // Fechando em conta corrente
                @ nLin, 000 PSAY PB6->PB6_NFORMA                     PICTURE "@!"
                @ nLin, 025 PSAY PB6->PB6_VAPURA                     PICTURE PesqPict("PB6","PB6_VAPURA",15)
                @ nLin, 044 PSAY PB6->PB6_VDIGIT                     PICTURE PesqPict("PB6","PB6_VAPURA",15)
                @ nLin, 063 PSAY (PB6->PB6_VAPURA - PB6->PB6_VDIGIT) PICTURE  PesqPict("PB6","PB6_VAPURA",15)
				nLin++;	nLin++
				nTotalI += PB6->PB6_VDIGIT
				nTotalC += PB6->PB6_VAPURA
			ENDIF
			dbSkip()
		END
   
		// Refazendo os totais
		@ nLin, 025 PSAY "---------------"
		@ nLin, 044 PSAY "---------------"
		@ nLin, 063 PSAY "---------------"
		nLin++
	
		nTotalD := (nTotalI - nTotalC) *(-1)
			
		@ nLin, 000 PSAY STR021
        @ nLin, 025 PSAY nTotalC        PICTURE  PesqPict("PB6","PB6_VAPURA",15)
        @ nLin, 044 PSAY nTotalI        PICTURE  PesqPict("PB6","PB6_VAPURA",15)
        @ nLin, 063 PSAY (nTotalD)      PICTURE  PesqPict("PB6","PB6_VAPURA",15)
	EndIf                     
	*/
	
End

Roda(0,"","P")
Set Filter To

If aReturn[5] == 1
   Set Printer To
   Commit
   ourspool(cWnrel) //Chamada do Spool de Impressao
Endif

MS_FLUSH() //Libera fila de relatorios em spool
	
RETURN()

/*
+----------+----------+----------------------------+--------------------+
|Programa  | CriaPerg |Autor  TI1469 - Paulo Felix | Data    02/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Atualizacao de perguntas SX1                               |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function CriaPerg()

LOCAL nFor1, nFor2
LOCAL aPerg

aPerg := { }

AADD(aPerg,{cPerg,"01",STR008,STR008,STR008,"MV_CH1","C",03,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","K20",""})
AADD(aPerg,{cPerg,"02",STR009,STR009,STR009,"MV_CH2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})

ValidPerg(aPerg,"KEX150")

Return()

/*
+----------+----------+----------------------------+--------------------+
|Programa  | NomeCaixa|Autor  TI1469 - Paulo Felix | Data    01/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Recuperar nome do caixa                                    |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function NomeCaixa(cCaixa)

aSvArea := GetArea()

dbSelectArea("SA6")
dbSetOrder(1)
IF dbSeek(xFilial()+cCaixa)
   cNomeCx   := SA6->A6_NOME
ELSE
   cNomeCx   := STR012 
ENDIF

RestArea(aSvArea)

RETURN(cNomeCx)
