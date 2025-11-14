#include "rwmake.ch"
#include "kexr310.ch"    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXR310   ºAutor  ³Paulo Felix (TI1469)º Data ³  08/22/2000 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprimir a lista de precos e codigos de barras cadastrados º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAutor     ³TI1469 - PAULO FELIX           Data Solicit:  18/09/2000    º±±
±±ºSolicitant³ANDERSON GUSMON                                             º±±
±±ºAlteracoes³ADAPTACAO DO PROGRAMA PARA O AP5 5.08                       º±±
±±º          ³                                                            º±±
±±ºAutor     ³Kelly Christine                Data Solicit:  05/01/2001    º±±
±±ºSolicitant³Cronograma Kodak                                            º±±
±±ºAlteracoes³Inclusao Parametros Filial De / Ate                         º±±
±±º          ³                                                            º±±
±±ºAutor     ³Ronaldo Ricardo                Data Solicit:  02/07/2003    º±±
±±ºSolicitant³Cronograma Kodak Versao 7.10                                º±±
±±ºAlteracoes³Inclusao do parametro se imprime cod. de barras e ao se-    º±±
±±º          ³lecionar apenas uma tabela e nao imprimir o cod. de bar-    º±±
±±º          ³ra a impressao saira em 80 colunas.                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION KEXR310()

		LOCAL cDesc1  		:= STR0001  // Este programa ira emitir a relacao dos precos
		LOCAL cDesc2  		:= STR0002  // selecionados pelo usuario.
		LOCAL cDesc3  		:= ""
		LOCAL cString 		:= "SB1"
		LOCAL aOrd    		:= {STR0003,STR0004,STR0005 } // Codigo / Grupo / Alfabetica
		LOCAL _aArea        := GetArea()

		PRIVATE nomeprog 	:= "KEXR310"
		PRIVATE wnrel    	:= "KEXR310"
		PRIVATE tamanho  	:= "G"
		PRIVATE titulo   	:= STR0006  // Lista de Precos
		PRIVATE aReturn  	:= {STR0007, 1,STR0008, 2, 2, 1,"",1 } // Zebrado / Administracao
		PRIVATE nLastKey 	:= 0
		PRIVATE cPerg    	:= "KEX310"

		Private cNomeArq
		Private cIndex

		Private _lComp 	:= .F.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica as perguntas selecionadas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CriaPerg()

		AjustaSX1(cPerg)

		Pergunte(cPerg,.F.)

		//+--------------------------------------------------------------+
		//| Variaveis utilizadas para parametros                         |
		//| mv_par01             // Filial De                            |
		//| mv_par02				 // Filial Ate                       |
		//| mv_par03             // Produto de                           |
		//| mv_par04             // Produto ate   		                 |
		//| mv_par05             // Grupo De                             |
		//| mv_par06             // Grupo ate                            |
		//| mv_par07             // Descricao De                         |
		//| mv_par08             // Descricao Ate                        |
		//| mv_par09             // Tabela a imprimir                    |
		//| mv_par10             // Salta Pag. por Fil?                  |
		//| mv_par11             // Imprime Codigo de Barra?			 |
		//+--------------------------------------------------------------+

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Envia controle para a funcao SETPRINT³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)

		If nLastKey = 27
			Return
		Endif

		SetDefault(aReturn,cString)

		If  nLastKey = 27
			Return
		Endif

		If Len(Alltrim(mv_par09)) == 1 .And. mv_par09 <> "*" .And. mv_par11 == 2
			_lComp 		:= .T.
			tamanho  	:= "P"	
			aReturn[4]	:= 1
		EndIf

		Processa({|lEnd| LJR310Proc(@lEnd,wnRel,cString)},Titulo)
		
		RptStatus({|lEnd| LJR310Imp(@lEnd,wnRel,cString)},Titulo)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui area de trabalho ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("TRB")
		DbCloseArea()
		FErase(cNomeArq+".DBF")
		FErase(cIndex+OrdBagExt())
		RestArea(_aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ljr310ProcºAutor  ³Kelly Christine     º Data ³  26/01/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria Arquivo Temporario para posterior Impressao.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³23.08.05³085769³Alteração no nome do campo de LK_CODPRO   ³±±
±±³            ³        ³      ³para LK_CODIGO.                           ³±±
±±³Danilo Calil³28.12.05³088344³Caso o mv_par11 for SIM e o _aCodBar maior³±±
±±³            ³        ³      ³que 1, carrega as informacoes dos outros  ³±±
±±³			   ³		³ 	   ³codigos de barras do mesmo produto		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ljr310Proc()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declara variaveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   _aCampos   := {}
Local   _aTam      := {}
Local   _aCodBar   := {}
Local   _cChvIndex := ""
Local   nContPos   := 2   //Contador e define a posicao dentro do _aCodBar para carregar o TRB->CODBAR 		
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Arquivo de Trabalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("B0_FILIAL");		AAdd(_aCampos,{"FILIAL", "C", aTam[1], aTam[2]})   
aTam:=TamSX3("LK_CODBAR");		AAdd(_aCampos,{"CODBAR", "C", aTam[1], aTam[2]})   
aTam:=TamSX3("B1_COD");			AAdd(_aCampos,{"CODPRO", "C", aTam[1], aTam[2]})   
aTam:=TamSX3("B1_DESC");		AAdd(_aCampos,{"DESC"  , "C", aTam[1], aTam[2]})   
aTam:=TamSX3("B1_GRUPO");		AAdd(_aCampos,{"GRUPO" , "C", aTam[1], aTam[2]})   
aTam:=TamSX3("B1_UM");			AAdd(_aCampos,{"UM"    , "C", aTam[1], aTam[2]})   
aTam:=TamSX3("B0_PRV1");		AAdd(_aCampos,{"PRV1"  , "N", aTam[1], aTam[2]})   
aTam:=TamSX3("B0_PRV2");		AAdd(_aCampos,{"PRV2"  , "N", aTam[1], aTam[2]})   
aTam:=TamSX3("B0_PRV3");		AAdd(_aCampos,{"PRV3"  , "N", aTam[1], aTam[2]})   
aTam:=TamSX3("B0_PRV4");		AAdd(_aCampos,{"PRV4"  , "N", aTam[1], aTam[2]})   
aTam:=TamSX3("B0_PRV5");		AAdd(_aCampos,{"PRV5"  , "N", aTam[1], aTam[2]})   
aTam:=TamSX3("B0_PRV6");		AAdd(_aCampos,{"PRV6"  , "N", aTam[1], aTam[2]})   
aTam:=TamSX3("B0_PRV7");		AAdd(_aCampos,{"PRV7"  , "N", aTam[1], aTam[2]})   
aTam:=TamSX3("B0_PRV8");		AAdd(_aCampos,{"PRV8"  , "N", aTam[1], aTam[2]})   
aTam:=TamSX3("B0_PRV9");		AAdd(_aCampos,{"PRV9"  , "N", aTam[1], aTam[2]})   
//Grava "S" se existir mais de um codigo de barra
aTam:=TamSX3("B1_MRP"); 		AAdd(_aCampos,{"BAR"   , "C", aTam[1], aTam[2]})   

cNomeArq := CriaTrab(_aCampos)
dbUseArea(.T.,,cNomeArq,"TRB",,,.F.) 
        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o indice de acordo com a ordem escolhida ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndex := CriaTrab(NIL,.F.)
If	aReturn[8] == 1
	_cChvIndex := "FILIAL+CODPRO"
ElseIf	aReturn[8] == 2
	_cChvIndex := "FILIAL+GRUPO+CODPRO"
ElseIf	aReturn[8] == 3
	_cChvIndex := "FILIAL+DESC"
EndIf
IndRegua("TRB",cIndex,_cChvIndex,,,STR0006)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Levantando os dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB0")
dbSetOrder(1)	//	FILIAL+COD
ProcRegua(RecCount())
DbSeek(mv_par01,.T.)
While !Eof() .AND. SB0->B0_FILIAL <= mv_par02

	IncProc()
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca o registro no cadastro de produtos ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SB1")
	DbSetOrder(1) // Filial + Cod
	If !DbSeek(xFilial("SB1")+SB0->B0_COD)
		DbSelectArea("SB0")
		DbSkip()
		Loop
	EndIf
	
	DbSelectArea("SB0")
	   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Analisa os filtros de acordo com os parametros ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	(SB0->B0_COD	<	mv_par03	.OR.	SB0->B0_COD		>	mv_par04) 	.OR.;
		(SB1->B1_GRUPO	<	mv_par05	.OR.	SB1->B1_GRUPO	>	mv_par06)
		
		DbSkip()
		Loop
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se tem codigo de barra ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aCodBar := {}
	DbSelectArea("SLK")
	DbSetOrder(2) // Filial + CodPro + CodBar
	DbSeek(xFilial("SLK")+SB0->B0_COD)
	While !Eof() .AND. SLK->LK_FILIAL==xFilial("SLK") .AND. SLK->LK_CODIGO == SB0->B0_COD
		AADD(_aCodBar,SLK->LK_CODBAR)
		DbSkip()
	Enddo
					
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava os dados levantados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("TRB",.T.)
	TRB->FILIAL := SB0->B0_FILIAL
	TRB->CODBAR := If(Len(_aCodBar)>0,_aCodBar[1],"")
	TRB->CODPRO := SB0->B0_COD
	TRB->DESC	:=	SB1->B1_DESC
	TRB->GRUPO	:=	SB1->B1_GRUPO
	TRB->UM		:=	SB1->B1_UM
	TRB->PRV1	:=	SB0->B0_PRV1
	TRB->PRV2	:=	SB0->B0_PRV2
	TRB->PRV3	:=	SB0->B0_PRV3
	TRB->PRV4	:=	SB0->B0_PRV4
	TRB->PRV5	:=	SB0->B0_PRV5
	TRB->PRV6	:=	SB0->B0_PRV6
	TRB->PRV7	:=	SB0->B0_PRV7
	TRB->PRV8	:=	SB0->B0_PRV8
	TRB->PRV9	:=	SB0->B0_PRV9  

	MsUnlock()									
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se tiver mais de um codigo de barra ³
	//³e o parametro mv_par11 for SIM,	   ³
	//³entao carrega as informacoes dos    ³
	//³outros codigos de barras            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par11 == 1 .AND. Len(_aCodBar)>1 
		While nContPos <= Len(_aCodBar)
			RecLock("TRB",.T.) 				
			TRB->FILIAL := SB0->B0_FILIAL	
			TRB->CODBAR := _aCodBar[nContPos] 		
			TRB->CODPRO := SB0->B0_COD		
			TRB->DESC	:=	SB1->B1_DESC	
			TRB->GRUPO	:=	SB1->B1_GRUPO	
			TRB->UM		:=	SB1->B1_UM
			TRB->PRV1	:=	SB0->B0_PRV1
			TRB->PRV2	:=	SB0->B0_PRV2
			TRB->PRV3	:=	SB0->B0_PRV3
			TRB->PRV4	:=	SB0->B0_PRV4
			TRB->PRV5	:=	SB0->B0_PRV5
			TRB->PRV6	:=	SB0->B0_PRV6
			TRB->PRV7	:=	SB0->B0_PRV7
			TRB->PRV8	:=	SB0->B0_PRV8
			TRB->PRV9	:=	SB0->B0_PRV9  
			MsUnlock()                             		
		
			nContPos ++
		End	
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Proximo registro da tabela de preços ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SB0")
	DbSkip()
Enddo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJR310Imp ºAutor  ³Paulo Felix (1469)  º Data ³  06/30/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±

±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fabio Fonga-³19.07.05³083758³Quando selecionada a opção de impressão   ³±± 
±±³ro          ³        ³      ³por grupo não totalizava por grupo.       ³±±
±±³            ³        ³      ³Saltar página após totalizar o grupo      ³±±
±±³            ³        ³      |quando o parâmetro salta página está igual³±±
±±³            ³        ³      ³a SIM.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
STATIC FUNCTION LjR310Imp(lEnd,wnRel,cString)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Declara Variaveis ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Local _cTitulo  := ""
		Local _cCabec1  := ""
		Local _cCabec2  := ""
		Local _cCBTxt   := SPACE(10)
		Local _cGrpAnt  := ""
		Local _cFilAnt  := ""
		
		Local _nTipo    := 0
		Local _nCBCont  := 00
		Local _nProdGrp := 0
		Local _nProdFil := 0
		Local _nProdGer := 0
		Local _nMax     := IIf(_lComp,60,55)
		Local nFor

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		li       := 80
		m_pag    := 01
		imprime  := .T.
		limite   := 189

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o Titulo do relatorio ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_cTitulo := STR0009   // TABELA DE PRECOS                                                        
		If	aReturn[8]	==	1
			_cTitulo 	:=	_cTitulo + " - " + STR0003
		ElseIf aReturn[8] == 2
			_cTitulo := 	_cTitulo + " - " + STR0004	
		ElseIf aReturn[8] == 3
			_cTitulo := 	_cTitulo + " - " + STR0005	   
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta Cabecalhos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par11 == 1                     
			_cCabec1 := STR0010   // CODIGO BARRAS   CODIGO PRODUTO  DESCRICAO DO PRODUTO           GRUPO UM PRECO 1      PRECO 2      PRECO 3      PRECO 4      PRECO 5      PRECO 6      PRECO 7       PRECO 8      PRECO 9
		Else
			_cCabec1 := STR0028	 //"FL CODIGO PRODUTO  DESCRICAO DO PRODUTO           GRUPO UM     "
		EndIf
		//                     xxxxxxxxxxxxxxx xxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx xxxxx xx 9,999,999.99 9,999,999.99 9,999,999.99 9,999,999.99 9,999,999.99 9,999,999.99 9,999,999.99  9,999,999.99 9,999,999.99
		//                     123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
		//                    0         1         2         3         4         5         6         7         8         9        10        11        12        13        14         15        16        17       18
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Completa o cabecalho com as denominacoes das tabelas de precos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_cCabec2 := ""
		If AT("*",mv_par09) <> 0
			For nFor := 1 To 9
				cSuf   := STRZERO(nFor,2)
		   		_cCabec1 += TRIM(GetMv("MV_TABPR"+cSuf))+SPACE(15-LEN(TRIM(GetMv("MV_TABPR"+cSuf))))
			Next nFor
		Else
			For nFor := 1 TO LEN(ALLTRIM(mv_par09))     
				cSuf := STRZERO(VAL(SubStr(ALLTRIM(mv_par09),nFor,1)),2)
				_cCabec1 += TRIM(GetMv("MV_TABPR"+cSuf))+SPACE(15-LEN(TRIM(GetMv("MV_TABPR"+cSuf))))
			Next nFor
		EndIf
		
		_nTipo := GetMv("MV_NORM")

		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Checa se existem dados para imprimir ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("TRB")
		SetRegua(RECCOUNT())
		dbGoTop()      

		If Bof() .And. EOF()  // nao existem produtos a serem listados
			Set Device To Screen
		 	Help(" ",1,"RECNO")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime o relatorio ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Else

			_cFilAnt	:=	TRB->FILIAL
			_cGrpAnt :=  ""
			_nProdGrp :=  0
	
			While !Eof()	
					
					IncRegua()
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se cancelado pelo operador ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    		If lEnd
				 		@ PROW()+1,001 PSay STR0011   // CANCELADO PELO OPERADOR
		       			Exit
		   			EndIf
		    
					IF li > _nMax	//55
						cabec(_cTitulo,_cCabec1,_cCabec2,nomeprog,tamanho,_nTipo)
					ENDIF
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se imprime por ordem de Grupo e destaca³
					//³ o grupo no relatorio                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aReturn[8] == 2
						IF _cGrpAnt <> TRB->GRUPO             
							_cGrpAnt := TRB->GRUPO
							_nProdGrp := 0
						
							@ li,000 		PSAY OemToAnsi(STR0030)
							@ li,pcol()+1	PSAY _cGrpAnt+" - "
							@ li,pcol()+1	PSAY Posicione("SBM",1,xFilial("SBM")+_cGrpAnt,"BM_DESC")
							li ++
						EndIf
					EndIf
   
					@ li,000			PSAY	TRB->FILIAL
		
					If mv_par11 == 1
						@ li,pCol()+1	PSAY 	IIf(!Empty(TRB->CODBAR),TRB->CODBAR,SPACE(LEN(TRB->CODBAR)))
					EndIf
		            
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Imprime sem codigos de barra ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

					@ li,pCol()+1	PSAY	TRB->CODPRO
					@ li,pCol()+1	PSAY	SubStr(TRB->DESC,1,30)
					@ li,pCol()+1	PSAY	TRB->GRUPO
					@ li,pCol()+1	PSAY	TRB->UM
		   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Caso a tabela selecionada seja "*" imprime todas as tabelas. ³
					//³ Senao imprime a tabela selecionada                           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
					If AT("*",mv_par09) <> 0
						FOR nFor := 1 to 9
			   				@li,pCol()+1	PSAY &("TRB->PRV"+ALLTRIM(STR(nFor))) 	Picture PesqPict("SB0","B0_PRV1")
			      		NEXT nFor
			   		Else
			    		FOR nFor := 1 TO LEN(ALLTRIM(mv_par09))
			    			@li,pCol()+1	PSAY &("TRB->PRV"+SUBSTR(ALLTRIM(mv_par09),nFor,1)) Picture PesqPict("SB0","B0_PRV"+SUBSTR(ALLTRIM(mv_par09),nFor,1))
			    		Next nFor
			    	EndIf

			    	li 			++
					_nProdGrp	++
					_nProdFil	++
					_nProdGer	++
			
					dbSkip()           
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se escolheu a ordem por grupo ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aReturn[8] == 2
						If _cGrpAnt <> TRB->GRUPO
							li ++
							@ li,006+LEN(STR0026)+LEN(xFilial("SB0"))	PSAY OemToAnsi(STR0025)
							@ li,pCol()+1								PSAY _nProdGrp Picture "@E 999,999,999"
							li += 2
						
							// Se pular pagina por filial, aproveita e salta pagina por grupo 
							If MV_PAR10	==	1	
								// Pula somente se filial diferente do grupo, para nao pular 2x
								If TRB->FILIAL == _cFilAnt
									cabec(_cTitulo,_cCabec1,_cCabec2,nomeprog,tamanho,_nTipo)
								EndIf
							EndIf
						EndIf
					EndIf
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se trocou a filial da impressao ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If	_cFilAnt	<>	TRB->FILIAL		.or.	Eof()
		      			li++
						IF li > _nMax	//55
							cabec(_cTitulo,_cCabec1,_cCabec2,nomeprog,tamanho,_nTipo)
						ENDIF      
						
						@ li,000			PSAY 	OemToAnsi(STR0026)	//	"Filial "
						@ li,pCol()+1   	PSAY	_cFilAnt
						@ li,pCol()+5		PSAY 	OemToAnsi(STR0025)	// "Qtde Produtos: "
		      			@ li,pCol()+1		PSAY	_nProdFil Picture "@E 999,999,999"
		      			
		      			li += 2
		      			_cFilAnt	:=	TRB->FILIAL
						_nProdFil	:=	0
		
						If	MV_PAR10	==	1	// Salta Pag por filial
							cabec(_cTitulo,_cCabec1,_cCabec2,nomeprog,tamanho,_nTipo)
						EndIf
					Endif
			EndDo
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Fim do relatorio ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If li > _nMax	//55
				cabec(_cTitulo,_cCabec1,_cCabec2,nomeprog,tamanho,_nTipo)
			EndIf

			li++
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Total Geral ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			@ li,000			PSAY 	OemToAnsi(STR0027)	//	"Geral  "
			@ li,pCol()+8		PSAY 	OemToAnsi(STR0025)	// "Qtde Produtos: "
			@ li,pCol()+1		PSAY	_nProdGer Picture "@E 999,999,999"
	
			Roda(_nCBCont,_cCBTxt,tamanho)
	
			Set Device To Screen

			If aReturn[5] = 1
				Set Printer To 
				dbCommitAll()
				OurSpool(wnrel)
			ENDIF

			MS_FLUSH()
		EndIf
RETURN
      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaPerg  ºAutor  ³TI1469 - Paulo Felixº Data ³  06/30/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualizacao de perguntas SX1                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function CriaPerg()

		LOCAL aPerg	:=	{}

		AADD(aPerg,{cPerg,"01",STR0020,STR0020,STR0020,"MV_CH1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
		AADD(aPerg,{cPerg,"02",STR0021,STR0021,STR0021,"MV_CH2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
		AADD(aPerg,{cPerg,"03",STR0013,STR0013,STR0013,"MV_CH3","C",15,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
		AADD(aPerg,{cPerg,"04",STR0014,STR0014,STR0014,"MV_CH4","C",15,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
		AADD(aPerg,{cPerg,"05",STR0015,STR0015,STR0015,"MV_CH5","C",04,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
		AADD(aPerg,{cPerg,"06",STR0016,STR0016,STR0016,"MV_CH6","C",04,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
		AADD(aPerg,{cPerg,"07",STR0017,STR0017,STR0017,"MV_CH7","C",30,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
		AADD(aPerg,{cPerg,"08",STR0018,STR0018,STR0018,"MV_CH8","C",30,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
		AADD(aPerg,{cPerg,"09",STR0019,STR0019,STR0019,"MV_CH9","C",09,0,0,"G","","mv_par09","1","1","1","","","","","","","","","","","","","","","","","","","","","","",""})
		AAdd(aPerg,{cPerg,"10",STR0022,STR0022,STR0022,"MV_CHA","N",01,0,0,"C","","mv_par10",STR0023,STR0023,STR0023,"","",STR0024,STR0024,STR0024,"","","","","","","","","","","","","","","","","",""})
		AAdd(aPerg,{cPerg,"11",STR0029,STR0029,STR0029,"MV_CHB","N",01,0,0,"C","","mv_par11",STR0023,STR0023,STR0023,"","",STR0024,STR0024,STR0024,"","","","","","","","","","","","","","","","","",""})	

		ValidPerg(aPerg,"KEX310")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AjustaSX1    ³Autor ³ Cesar Valadao        ³Data³ 07/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ajusta perguntas do SX1                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1(cPerg)

		// Adiciona pergunta da V710 do KRMS
		If !SX1->(dbSeek(cPerg+"11")) 
			PutSx1(cPerg,"11",STR0029,STR0029,STR0029,"MV_CHB","N",01,0,0,"C","",  "","","","mv_par11",STR0023,STR0023,STR0023,        "",STR0024,STR0024,STR0024,"","","","","","","","","")
		EndIf
Return