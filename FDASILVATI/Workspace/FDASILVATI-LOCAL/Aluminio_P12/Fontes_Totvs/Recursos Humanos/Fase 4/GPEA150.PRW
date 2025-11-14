#include "Protheus.ch"
#include "inkey.ch"
#include "setcurs.ch"
#include "siga.ch"
#INCLUDE "GPEA150.CH"
#define Confirma 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±                 
±±³Fun‡…o    ³ GPEA150  ³ Autor ³ J.Ricardo               ³ Data ³ 20.02.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao Parametros                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Silvia     ³10/04/03³------  ³ Filtro para Parametros que nao seram uti-³±±
±±³            ³        ³------  ³ lizados na Rep.Domin.                    ³±±
±±³ Mauro      ³14/10/03³------  ³ Aumelinhas da Getdados                   ³±±
±±³ Ricardo D. ³02/02/05³071931  ³ Incluir campo Tipo de Contrato na tabela ³±±
±±³            ³        ³------  ³ 15 para tratar Determinado/Indeterminado.³±±
±±³ Emerson    ³03/03/05³FNC387  ³ Ajustar Valid C.Custo do parametro 15.   ³±±
±±³ Emerson    ³10/03/05³079619  ³ Permitir cadastrar mes 13 no parametro 15³±±
±±³ Emerson    ³10/11/05³------  ³ Filtrar tabelas para o BRASIL.           ³±±
±±³ Emerson    ³22/03/06³------  ³ Liberada a tabela 02 para o Brasil.      ³±±
±±³ Mauricio T.³05/10/06³------  ³Tratamento para AS/400.                   ³±±
±±³Luiz Gustavo|03/01/07³Melhor  ³Inclusao da funcao MenuDef() para versao  ³±±  
±±³      	   ³--------³------  ³ 9.12.                                    ³±± 
±±³ Silvia T   ³29/02/08³138113  ³Localizacao Bolivia                       ³±±
±±³ Emerson R  ³06/06/08³------  ³Localizacao Portugal                      ³±±
±±³ Silvia T   ³29/08/08³150586  ³Localizacao Argentina-Parametros nao usad.³±±
±±³ Ademar Jr. ³20/10/08³154305  ³Criado a funcao AcertHLP                  ³±±
±±³ Renata     ³29/10/08³31692008³ Adequacao parametro 15 com a folha padrao³±±
±±³            ³        ³        ³ (inclusao\ajustes de campos)				³±±
±±³ Kelly      ³24/11/08³--------³ Adequacao parametros para VEN e COL.     ³±±
±±³Francisco Jr³18/01/09³--------³ Compatibilizado para Gestao Corporativa  ³±±
±±³Christiane V³25/03/10³--------³ Ajuste das substrings que utilizam o     ³±±
±±³            ³        ³62122010³ código da filial (RX_COD)                ³±±
±±³Rodrigo L.  |04/01/11³000000295732010³Ajuste de rotinas dos módulos p/ 	³±± 
±±³            ³--------³---------------³atender a Nova Interface Totvs 11	³±±
±±³            ³--------³---------------³utilizando a função MsAdvSize(p/ 	³±±
±±³            ³--------³---------------³flexibilidade da tela de acordo  	³±± 
±±³            ³--------³---------------³com a resolução). E reescrita das	³±±
±±³            ³--------³---------------³janelas que ainda possuem Barra  	³±±
±±³            ³--------³---------------³de botões, para utilização da    	³±±
±±³            ³--------³---------------³Enchoicebar. 			  			³±±
±±³            ³        ³62122010³ código da filial (RX_COD) Inclusao em X32³±± 
±±³Alex        ³18/02/11³30022011³ X32_CODHOM Utilizado no TRCT - Homolognet³±±
±±³Tiago Malta ³08/07/11³145282011³Alterado as telas para a versao p11.5.   ³±±
±±³Mauricio T. ³23/08/11³207662011³Liberacao dos itens da COS e DOM.        ³±± 
±±³Christiane V³24/10/11³265872011³Alteração no MenuDef()                   ³±±
±±³Emerson Camp³21/11/11³298092011³Liberacao dos itens da Australia         ³±±  
±±³Christiane V³30/12/11³265872011³Correção da apresentação da mensagem na  ³±±
±±³            ³        ³   TDVIRR³primeira inclusão de parâmetros          ³±± 
±±³Emerson Camp³09/03/12³052832012³Implementação de rotina para alterar o   ³±±
±±³            ³        ³   TEPUF2³titulo e descricao para espanhol         ³±± 
±±³Raquel Hager³09/04/12³082842012³Loc. Rep. Dominicana - liberacao de      ³±±
±±³            ³        ³   TETDQA³apenas parametros 02, 03 e 06.           ³±± 
±±³A. Shibao   ³08/05/13³   THB669³Incluidas fVerX14Dec e AcertX14 (atualiza³±±
±±³            ³        ³         ³o parametro empresa - ref. desoneracao). ³±± 
±±³            ³		   ³		  ³Update versao 11 GSP.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programador ³ Data   ³ PRJ/REQ-Chamado ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ademar Jr.  ³01/10/13³PRJ. M_RH001     ³-Quando for Brasil e utiliza Gestao Publica,³±±
±±³	           ³        ³REQ. 002098      ³ inibe tambem a apresentacao das tabelas:   ³±±
±±³	           ³        ³                 ³ --> 05|19|41|46.                           ³±±
±±³Allyson M   ³22/01/14|TIFHHH	   		   |Ajuste p/ layout ano base 2013 criação do   ³±±
±±³            ³        |      	   		   |campo Tipo Ponto no parametro 45 - RAIS	   ³±±
±±³Mariana M.  ³16/06/14³TII100			   ³Adequação eSocial para base Gestão Publica  ³±±
±±³Mariana M.  ³06/02/15³TRMUB1      	   ³Ajuste na funcao gp150Mnt() p/ nao permitir ³±±
±±³            ³        ³            	   ³que seja incluido registro com datas no pa- ³±±
±±³            ³        ³            	   ³rametro 45 (RAIS 2014)   				      ³±±
±±³J. Penaloza ³30/03/15³TS3516			   ³Se modifica la rutina para que solo muestre ³±±
±±³            ³        ³           	   ³para chile los parametros 02, 03 y 06 Chile.³±±
±±³Hugo A. Hdez³24/06/15³TSSBRA			   ³Se modifica la rutina para que muestre el   ³±±
±±³            ³        ³           	   ³parametro 59 para Chile.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPEA150()
	Local aAliasReg :={}
	
	Private aRotina := MenuDef()
	Private cCadastro := OemToAnsi(STR0010)  //"Cadastro de Parƒmetros"
	Private nTotLinhas := 0
	Private nLinAcols
	Private cTFilCor := Space(Len(SR5->R5_FILIAL) - FWGETTAMFILIAL)
	Private cFilterSR5 := 'R5_ORDEM == "00" '      
	Private lGpea150Inc := .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. Se existir o ³
	//³parametro MV_VDFLOGO eh porque eh GSP-MP (novo modelo de GSP).        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Private cGsPubl := SuperGetMv("MV_GSPUBL",,"1")
	If cGsPubl == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
	   cGsPubl := "3"
	EndIf
	
	AcertHLP()	//# Ajustar Help de campo pro Mexico
	
	If cPaisLoc == "MEX"
		AjustaX61() 
	Endif	
	
	If cPaisLoc == "ARG"
		cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "01|04|05|08|09|10|11|14|15|19|20|22|24|26|32|35|39|41|44|45|46|58|60|61|62|63|64|65|66|67|68|69|70")'
	Elseif cPaisLoc $ "PAR"
		cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "04|05|08|09|14|15|20|22|24|26|32|35|39|41|44|45|46|58")'
	ElseIf cPaisLoc == "CHI"
		cFilterSR5 += '.AND. (SubStr(R5_CAMPO,1,2) $ "02|03|06|59")'
	ElseIf cPaisLoc == "URU"
		cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "04|05|08|09|10|14|15|20|22|24|26|32|35|39|41|44|45|46|58")'
	ElseIf cPaisLoc == "MEX"
		cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "01|04|05|08|09|10|11|14|15|19|20|22|24|26|32|35|39|41|44|45|46|58")'
	ElseIf cPaisLoc == "BRA" .And. cGsPubl <> "3"
		cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "01|08|09|10|11|20|22|26|35|39|58|")'
	ElseIf cPaisLoc == "BRA" .And. cGsPubl == "3"
		cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "01|08|09|10|11|20|22|26|35|39|58|05|19|41|46|")'
	ElseIf cPaisLoc == "BOL"
		cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "01|04|05|08|09|10|11|14|15|19|20|22|24|26|32|35|39|41|44|45|57|58")'
	ElseIf cPaisLoc == "PTG"
		cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "01|04|05|08|09|10|11|14|15|19|20|22|24|26|32|35|39|41|44|45|57|58")'
	ElseIf cPaisLoc == "VEN"
		cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "01|04|05|08|09|10|11|14|15|19|20|22|24|26|32|35|39|41|44|45|46|57|58")'
	ElseIf cPaisLoc == "COL"
		cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "01|04|05|08|09|10|11|14|15|19|20|22|24|26|32|35|39|41|44|45|46|57|58")'
	ElseIf cPaisLoc == "PER"
    	cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "01|04|05|08|09|10|11|14|15|19|20|22|24|26|32|35|39|41|44|45|46|57|58")'
	ElseIf cPaisLoc == "COS"
    	cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "01|04|05|08|09|10|11|14|15|19|20|22|24|26|32|35|39|41|44|45|46|57|58|59|61")' 
	ElseIf cPaisLoc == "DOM"
		cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "01|04|05|08|09|10|11|14|15|19|20|22|24|26|32|35|39|41|44|45|46|58|59|60|61|62|63|65|66|67|68|69|70|71|72|73|99")'
	ElseIf cPaisLoc == "AUS"
		cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "01|03|04|05|07|08|09|10|11|12|13|14|15|16|17|18|19|20|21|22|23|24|25|26|27|28|29|30|31|32|33|34|35|36|37|38|39|40|41|42|43|44|45|46|47|48|49|50|51|52|53|54|55|56|57|58|60|61|62|63|64|65|66|67|68|69|70")'
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inclui novos codigos de Afastamento de acordo com a versao 5.0 da SEFIP  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncAfast()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	__GPESR5PA := .T.
	
	Chk_Pack("SRX",20)
	
	//--Acerto do indice parametro 15,estava com chave compactada e esta sendo tirado
	Convert15()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inclui ou altera parametros do SIGAGPE.                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	fAltSr5()

	//Ajuste exclusivo para Folha GSP
	If cPaisLoc == "BRA"
		AcertX14()
	EndIf
	
	//-- Inclusao de campo Ano na chave para o parametro 45.                                                                              
	aAliasReg:={}
	
	If fInsArq45(cFilial, aAliasReg)
		If Convert45()
			fAltArqSR5( aAliasReg)
			fAtualHelp(cFilial)
		Endif	 
	Endif
	
	dbSelectArea("SR5")
	dbSetOrder(1)
	Set Filter to &cFilterSR5.
	dbGoTop()

	MBrowse(NIL, NIL, NIL, NIL, "SR5")
	
	dbSelectArea("SR5")
	Set Filter To
	dbSetOrder(1)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp150Mnt  ³ Autor ³ R.H.                  ³ Data ³ 10.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Manutencao de Parametros                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gp150Mnt(ExpC1,ExpN1,ExpN2)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA150                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp150Mnt(cAlias,nReg,nOpcx)

Local nCnt 			:= 0
Local nFreeze
Local cDeonde  		:= ""
Local nUsar    		:= 0
Local lRepara  		:= .T.
Local a150Field		:= {}
Local nSavRec  		:= RecNo()
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local oGet			:= NIL

Private cTip    	:= SUBS(SR5->R5_ARQUIVO,2,2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada espec¡fica para o Parƒmetro Semanas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTip == "01"
	GpeA170()
	Return( Nil )
Elseif cTip == "02"
	GpeA200(nOpcx)
	Return( Nil )
ElseIf cTip == "59"  .or. cTip == "45"
	dDataBase := cTod(" / / ")	
Endif

Set Filter To
cAlias := "SRX"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria array de campos alteraveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a entrada de dados do arquivo                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aTELA[0][0],aGETS[0],aHeader[0],Continua:=.F.,nUsado:=0
        

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o cabecalho                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX2")
	dbSeek(cAlias)
	dbSelectArea("SR5") 
	dbSetOrder(2)                                        
	dbSeek(RHTamFilial(xFilial("SR5")) + "X" + cTip)
	nRegistros := If(R5_TAMANHO<=0,1,R5_TAMANHO)
	cTodos     := R5_TIPO
	cParametro := R5_DESCRIC
	nFreeze    := VAL(R5_RELACAO)

	While !EOF() .And. ( R5_ARQUIVO = "X" + cTip )
		If R5_usado != " " .And. cNivel >= Val( R5_NIVEL )
			nUsado++
			AADD(aHeader,{ Trim( R5_TITULO ),R5_CAMPO,R5_PICTURE,R5_TAMANHO,R5_DECIMAL,;
										R5_VALID,R5_USADO,R5_TIPO,R5_F3,R5_RESERV,VAL(R5_ORDEM),VAL(R5_POSICAO),R5_CHAVE } )
		Endif
		dbSkip()
	EndDo

	dbSetOrder(1)
	If Len(aHeader) = 0
		Help(" ",1,"A150SSR5")
		Exit
	Endif

	nCnt := 0
	dbSelectArea("SRX")
	dbSetOrder(2)
	dbSeek(cTip)
	While ! Eof() .And. RX_TIP = cTip
		nCnt ++
		dbSkip()
	Enddo
    If nCnt > 0  .And. nOpcx = 3    //--Quando Inclusao e existir Registro 
		If lGpea150Inc			
			lGpea150Inc := .F.	
			Exit
		EndIf    
		Help(" ",1,"A150CPFIL")
		Exit
    Elseif nCnt = 0 .And. nOpcx # 3  //--Quando Nao for Inclusao e nao existir Registro
		Help(" ",1,"A150CPFIL1")
		Exit
	Endif
	nCnt := Int(nCnt/nRegistros)
	nCnt := If (nOpcx = 3,1,nCnt)
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona ponteiro do arquivo cabeca e inicializa variaveis  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    PRIVATE aCOLS[nCnt][nUsado+If(nOpcx=2.Or.nOpcx=6,0,1)]
	nItens := nCnt := 0                                             

	If nOpcx # 3
	    If cTip == "15"
			fCarrega15(nRegistros,@nItens,nOpcx)    
	    Else
			dbSeek( cTip )
			While !Eof() .And. RX_TIP = cTip
				nReg := 1
				nCnt ++
				If nCnt > Len(aCols)
					lRepara := .F.
					Help(" ",1,"A150REPARA")
					Exit
				Endif
				While ! Eof() .And. RX_TIP = cTip .And. nReg <= nRegistros
					dbSelectArea("SR5")
					dbSeek(RHTamFilial(xFilial("SR5")) + "X" + cTip + STRZERO(nReg,2) )
					While !EOF() .And. ( R5_ARQUIVO = "X" + cTip ) .And. VAL(R5_REG) <= nReg
						IF R5_usado != " " .And. cNivel >= Val( R5_NIVEL )
							nUsar := VAL(SR5->R5_POSICAO)
							nItens ++
							cDeOnde := "SRX->" + IF (SR5->R5_DEONDE = "RX_CODCHAVE","RX_COD",SR5->R5_DEONDE)
							If R5_TIPO = "C"
								aCOLS[nCnt,nUsar] := Subs(&cDeOnde,R5_DE,R5_QUANTOS)
							ElseIf R5_TIPO = "N"
								aCOLS[nCnt,nUsar] := VAL(Subs(&cDeOnde,R5_DE,R5_QUANTOS))
							ElseIf R5_TIPO = "D"
								aCOLS[nCnt,nUsar] := if( "/" $ subs(&cDeOnde,R5_DE,R5_QUANTOS), CTOD((Subs(&cDeOnde,R5_DE,R5_QUANTOS)),"DDMMYY"),StoD((SubStr( &cDeOnde,R5_DE,R5_QUANTOS )),"DDMMYY" )	)
							Endif
						Endif
						dbSkip()
					EndDo
					dbSelectArea("SRX")
					nReg ++
					dbSkip()
				EndDo
				If nOpcx = 4
					aCOLS[nCnt][nUsado+1] := .F.
				Endif	
				nReg ++
			EndDo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Utilizada para validar se Mes/Ano podem ser alterados³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTip == "45"
			   nTotlinhas:= nCnt
  			Endif 
	    Endif
		If !lRepara
			Exit
		Endif

		If nItens = 0
			Help(" ",1,"A150SP")
			Exit
		Endif
    Else
		dbSelectArea(cAlias)
		nCnt := 1
		nReg := 1
		dbSelectArea("SR5")
		dbSeek(RHTamFilial(xFilial("SR5")) + "X" + cTip + STRZERO(nReg,2) )
		While !EOF() .And. ( R5_ARQUIVO = "X" + cTip )
	
			While !EOF() .And. ( R5_ARQUIVO = "X" + cTip ) .And. VAL(R5_REG) <= nReg
				IF R5_usado != " " .And. cNivel >= Val( R5_NIVEL )
					nUsar := VAL(SR5->R5_POSICAO)
					If R5_TIPO = "C"
						aCOLS[1,nUsar] := SPACE(R5_TAMANHO)
					ElseIf R5_TIPO = "N"
						aCOLS[1,nUsar] := 0
					ElseIf R5_TIPO = "D"
						aCOLS[1,nUsar] := CTOD("")
					Else
						nUsar --
					Endif
				Endif
				dbSkip()
			EndDo
			nReg ++
		Enddo
		aCOLS[1,nUsado+1] := .F.  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Utilizada para validar se Mes/Ano podem ser alterados³
		//³ no parametro 15. Funcao fValMesano                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTotLinhas := 0
	Endif	        
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }
	aAdd( aObjCoords , { 000 , 020 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
	
	nOpca := 0
	
	DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0011 + cTip) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL //"Parƒmetro "
	
		@ aObjSize[1,1]+5, aObjSize[1,2]+5 SAY OemToAnsi(cTip+"  -  "+cParametro) OF oDlg PIXEL
	
		oGet := MSGetDados():New(aObjSize[2,1],aObjSize[2,2],aObjSize[2,3],aObjSize[2,4],nOpcx,"gp150LinOk","gp150TudOk","",If(nOpcx=2.Or.nOpcx=6,Nil,.T.),,nFreeze,.F.,4000)
		oGet:lf3Header := .T.
   	
   	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,If(oGet:TudoOk(),oDlg:End(),nOpca:=0)},{||oDlg:End()}) CENTERED

	If nOpcA == Confirma
		Begin Transaction
			nCnt := 0
			dbSelectArea(cAlias) 
			dbSetOrder(2)
			//--Alteracao
			If nOpcx = 4
				dbSeek(cTip)
				While !Eof() .And. RX_TIP = cTip
					RecLock(cAlias,.F.,.T.)
					nCnt ++
					dbDelete()
					MsUnlock()
					dbSkip()
				Enddo
			Endif
			//--Gravacao na Inclusao e Alteracao        
			If nOpcx = 3 .Or. nOpcx = 4
				gp150Grava(cAlias,cTip)   
				If nOpcx == 3
					lGpea150Inc	:= .T.
				EndIf				
				//Processa Gatilhos
				EvalTrigger()
			Endif	
			//--Delecao			
			If nOpcx = 6
				F150Dele()
			Endif	
		End Transaction
	Endif
	Exit
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias := "SR5"
dbSelectArea(cAlias)
Set Filter to &cFilterSR5.
Go nSavRec
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp150Imp  ³ Autor ³ Fernando Joly         ³ Data ³ 04.06.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Impressao de Parametros                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gp150Imp(ExpC1,ExpN1,ExpN2)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA150                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp150Imp(cAlias,nReg,nOpcx)
Local cSaveMenuh,nCnt,GetList:={}
Local nFreeze
Local cDeonde := ''
Local nUsar   := 0
Local cDet1   := ''
Local lEnd    := .F.
Local lRepara := .T.
Local X

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva a integridade dos dados                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local a150Field := {}
Local nSavRec   := RecNo()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Locais (Basicas)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1  := 'Parametro '
Local cDesc2  := 'Ser  impresso de acordo com os Parametros solicitados pelo'
Local cDesc3  := 'usuario.'
Local cString := 'SX3' // alias do arquivo principal (Base)
Local aOrd    := {} //Ordem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Private(Basicas)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aReturn  := { 'Zebrado',2,'Administra‡„o',1,2,1,'',1 }
Private NomeProg := 'GPEA'
Private aLinha   := {}
Private nLastKey := 0
Private cPerg    := ''
Private cTip     := SUBS(SR5->R5_ARQUIVO,2,2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Utilizadas na funcao IMPR                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private Titulo   := 'IMPRESSAO DE PARAMETROS - '
Private AT_PRG   := 'GPEA'
Private wCabec0  := 1
Private wCabec1  := ''
Private Contfl   := 1
Private Li       := 0
Private nTamanho := 'P'

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada espec¡fica para o Parƒmetro Semanas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTip $ '01,02'
	If cTip = '01'
		// GpeA170()
		Help(' ',1,'NODISPOPC')
	Else
		//GpeA200(nOpcx)
		Help(' ',1,'NODISPOPC')
	Endif
	Return( Nil )
Endif
Set Filter To
cAlias := 'SRX'

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria array de campos alteraveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a entrada de dados do arquivo                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aTELA[0][0]
	Private aGETS[0]
	Private aHeader[0]
	Private Continua := .F.
	Private nUsado   := 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o cabecalho                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX2")
	dbSeek(cAlias)
	dbSelectArea("SR5")
	dbSetOrder(2)
	dbSeek(RHTamFilial(xFilial("SR5")) + 'X' + cTip )
	nRegistros := If(R5_TAMANHO<=0,1,R5_TAMANHO)
	cTodos     := R5_TIPO
	cParametro := R5_DESCRIC
	nFreeze    := VAL(R5_RELACAO)

	Do While !EOF() .And. ( R5_ARQUIVO = "X" + cTip )
		If R5_usado != ' ' .And. cNivel >= Val( R5_NIVEL )
			nUsado++
			AADD(aHeader,{ Trim( R5_TITULO ),R5_CAMPO,R5_PICTURE,R5_TAMANHO,R5_DECIMAL,;
										R5_VALID,R5_USADO,R5_TIPO,R5_F3,R5_RESERV,VAL(R5_ORDEM),VAL(R5_POSICAO),R5_CHAVE } )
		Endif
		dbSkip()
	EndDo

	dbSetOrder(1)
	If Len(aHeader) = 0
		Help(' ',1,'A150SSR5')
		Exit
	Endif

	nCnt := 0
	dbSelectArea(cAlias)
	dbSetOrder(2)
	dbSeek(cTip)

	Do While ! Eof() .And. RX_TIP = cTip
		nCnt ++
		dbSkip()
	Enddo

	nCnt := Int(nCnt/nRegistros)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona ponteiro do arquivo cabeca e inicializa variaveis  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aCols [ nCnt , nUsado ]

	nItens := nCnt := 0
    If cTip == "15"
		fCarrega15(nRegistros,@nItens,nOpcx)    
    Else
	
		dbSeek(cTip)
		Do While ! Eof() .And. RX_TIP = cTip
			nReg := 1
			nCnt ++
			If nCnt > Len(aCols)
				lRepara := .F.
				Help(' ',1,'A150REPARA')
				Exit
			Endif
	
			Do While ! Eof() .And. RX_TIP = cTip .And. nReg <= nRegistros
				dbSelectArea('SR5')
				dbSeek(RHTamFilial(xFilial("SR5")) + 'X' + cTip + STRZERO(nReg,2) )
				Do While !EOF() .And. ( R5_ARQUIVO = "X" + cTip ) .And. VAL(R5_REG) <= nReg
					IF R5_USADO != ' ' .And. cNivel >= Val( R5_NIVEL )
						nUsar := VAL(SR5->R5_POSICAO)
						nItens ++
						cDeOnde := 'SRX->' + IF (SR5->R5_DEONDE = 'RX_CODCHAVE','RX_COD',SR5->R5_DEONDE)
						If R5_TIPO == 'C'
							aCOLS[nCnt,nUsar] := Subs(&cDeOnde,R5_DE,R5_QUANTOS)
						ElseIf R5_TIPO == 'N'
							aCOLS[nCnt,nUsar] := VAL(Subs(&cDeOnde,R5_DE,R5_QUANTOS))
						ElseIf R5_TIPO == 'D'
							aCOLS[nCnt,nUsar] := if( "/" $ subs(&cDeOnde,R5_DE,R5_QUANTOS), CTOD((Subs(&cDeOnde,R5_DE,R5_QUANTOS)),"DDMMYY"),StoD((SubStr( &cDeOnde,R5_DE,R5_QUANTOS )),"DDMMYY" )	)
						Endif
					Endif
					dbSkip()
				EndDo
				dbSelectArea('SRX')
				nReg ++
				dbSkip()
			EndDo
			nReg ++
		EndDo
    EndIf
	If !lRepara
		Exit
	Endif

	If nItens == 0
		Help(" ",1,"A150SP")
		Exit
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia controle para a funcao SETPRINT                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTit     := Titulo + Upper(AllTrim(cParametro))
	cDesc1   += AllTrim(cParametro)
	NomeProg += StrZero(Val(cTip),3)
	At_Prg   += StrZero(Val(cTip),3)
	Titulo   += Upper(AllTrim( ftAcento(cParametro) ))

	For X := 1 to Len(aHeader)
		If aHeader[X,7] == 'X'
			cDet1   := Upper( AllTrim(ftAcento(aHeader[X,1])) ) + ' '
			If Len(wCabec1) + Max(aHeader[X,4]+aHEader[X,5] ,;
					Len(aHeader[X,1]) + 1 ) > 220
				Exit
			EndIf
			wCabec1 += cDet1 + Space(Max(aHeader[X,4]+aHEader[X,5] ,;
				Len(aHeader[X,1]) + 1 ) - Len(cDet1) )
		Else
			Loop
		EndIf
	Next X

	aReturn[4] := If(Len(wCabec1)>80,1,2) // 1=Comprimido 2=Normal
	cTamRel    := nTamanho := If(aReturn[4]==1,'G','P')

	If aReturn[4] == 2 .And. Len(Titulo) > 42
		Titulo := Left(Titulo,42)
	EndIf

	WnRel :='GPEA'+ StrZero(Val(cTip),3) // Nome Default do relatorio em Disco
	WnRel :=SetPrint(cString,WnRel,cPerg,cTit,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,cTamRel)

	If nLastKey == 27
		Exit
	Endif
	SetDefault(aReturn,cString)
	If nLastKey == 27
		Exit
	Endif

	RptStatus({|lEnd| GA150Imp(@lEnd,WnRel,cString)},titulo)
	Exit
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SRX')
dbSetOrder(1)
cAlias := 'SR5'
dbSelectArea(cAlias)
Set Filter to &cFilterSR5.
Go nSavRec
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GA150Imp ³ Autor ³ R.H. - Fernando Joly  ³ Data ³ 08.05.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao de Parametros.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GA150Imp(lEnd,WnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd        - A‡Æo do Codelock                             ³±±
±±³          ³ WnRel       - T¡tulo do relat¢rio                          ³±±
±±³Parametros³ cString     - Mensagem			                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gen‚rico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GA150Imp(lEnd,WnRel,cString)
Local cDet      := ""
Local cConteudo := ''
Local X
Local Y

SetRegua(Len(aCols))

FOR X := 1 to Len(aCols) // Impressao do Conteudo dos Parametros

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Movimenta Regua Processamento                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncRegua()

	For Y := 1 to Len(aHeader)
		If aHeader[Y,7] == 'X'
			If ValType(aCols[X,Y]) == 'N'
				cPict := '@E' + Replicate('9',aHeader[Y,4])
				If aHeader[Y,4] > 0
					cPict += '.'+Replicate('9',aHeader[Y,5])
				EndIf
				cConteudo := AllTrim( Transform( aCols[X,Y], cPict ) ) + ' '
			ElseIf ValType(aCols[X,Y]) == 'D'
				cConteudo := DtoC(aCols[X,Y]) + ' '
			Else
				cConteudo := ftAcento(aCols[X,Y]) + ' '
			EndIf
			If Len(cDet) + Max( Len(aHeader[Y,1]) + 1 , ;
					aHeader[Y,4] + aHeader[Y,5] ) > 220
				Exit
			EndIf
			cDet += cConteudo + Space( Max( Len(aHeader[Y,1]) + 1 , ;
				aHeader[Y,4] + aHeader[Y,5] ) - Len(cConteudo) )
		Else
			Loop
		EndIf
	Next Y

	Impr(cDet,'C')
	cDet := ''

NEXT X
Impr('','F')

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Termino do Relatorio                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Set Device To Screen

If aReturn[5] == 1
	Set Printer To
	dbCommit()
	OurSpool(WnRel)
Endif

MS_Flush()
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³                                                                       ³±±
±±³                                                                       ³±±
±±³                   ROTINAS DE CRITICA DE CAMPOS                        ³±±
±±³                                                                       ³±±
±±³                                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp150Grava³ Autor ³ J. Ricardo            ³ Data ³ 20.02.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava no arquivo de Valores Variaveis                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gp150Grava                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp150Grava(cAlias,cTip)
Local cChaveRX_COD 	:= ""
Local cInclFilial 	:= cFilial
Local nLin 			:= 0
Local nCol			:= 0
Local nLInAtivas 	:= 0
Local cRelacao      := ""
Local cCC2 			:= ""
Local cPD2			:= ""
Local nCnt			:= 0
Local cTpCont2 := ""
Local nTamCod       := TamSX3("RX_COD")[1]
Local nTamTxt       := TamSX3("RX_TXT")[1]

AEVAL(aCols,{ |x| If(x[nUsado+1]=.F.,++nLin,nLin) } )

Private aColsGrava [ nLin , nUsado ]

ASort(aHeader,,,{|x,y| x[11] < y[11] })

nLinAtivas := 0
For nLin := 1 To Len(aCols)
	If aCols[nLin,nUsado+1] = .F.
		++ nLinAtivas
		For nCol := 1 To Len(aHeader)
			aColsGrava [nLinAtivas,nCol] := aCols[nLin,aHeader[ncol,12]]
		Next
	Endif
Next

aCols := Aclone(aColsGrava)

For nCnt =1 TO Len(aCols)
	If substr(aHeader[1,2],1,3) == "X15"
		If aCols[nCnt,6]==0 .and. aCols[nCnt,7]==0 .and. aCols[nCnt,8]==0
			loop
		EndIf
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Esta variavel sera usada no inicializador padrao do parametro³
	//³ 15.                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinAcols := nCnt

	cChaveRX_COD := ""
	nCol := 0
	nReg := 1
	cCod := SPACE(nTamCod)
	cTxt := SPACE(nTamTxt)
	dbSelectArea("SR5")
	dbSeek(RHTamFilial(xFilial("SR5")) + "X" + cTip + STRZERO(nReg,2) )
	While !EOF() .And. ( R5_ARQUIVO = "X" + cTip  )
		While !EOF() .And. ( R5_ARQUIVO = "X" + cTip ) .And. VAL(R5_REG) = nReg
			If  R5_TIPO = "F"
				If cTip = "15"
				    cRelacao := InitPad(SR5->R5_RELACAO)
				    cRelacao := if(ValType(cRelacao)=="N",alltrim(str(cRelacao)),cRelacao)
				Else
				    cRelacao := AllTrim(SR5->R5_RELACAO)
				Endif    				    
				IF R5_DEONDE = "RX_TXT"                                   
					cTxt := If(R5_DE=1,"",Subs(cTxt,1,(R5_DE-1)))+SUBS(cRelacao,1,R5_TAMANHO)+Subs(cTxt,R5_DE+R5_QUANTOS,nTamTxt-(R5_DE+R5_QUANTOS))
				ELSEIF R5_DEONDE = "RX_COD"
					cCod := If(R5_DE=1,"",Subs(cCod,1,(R5_DE-1)))+SUBS(cRelacao,1,R5_TAMANHO)+Subs(cCod,R5_DE+R5_QUANTOS,nTamCod-(R5_DE+R5_QUANTOS))
				ENDIF
			ElseIf ( R5_usado != " " .And. cNivel >= Val( R5_nivel ) )
				nCol ++
				IF R5_DEONDE = "RX_TXT"
					cTxt := If(R5_DE=1,"",Subs(cTxt,1,(R5_DE-1)))+a150Transf(aCOLS[nCnt,nCol])+Subs(cTxt,R5_DE+R5_QUANTOS,nTamTxt-(R5_DE+R5_QUANTOS))
					//-- Guarda os codigos de C.custo e verba para grava-los no segundo registro 
    				If cTip == "15" .and. Alltrim(R5_CAMPO) $"X15_PD"
    				   If Alltrim(R5_CAMPO) $"X15_PD"		
	    				   cPD2 := cTxt
	    			   EndIf	   
    				ElseIf cTip == "15" .and. Alltrim(R5_CAMPO) $ "X15_TPCONT"
    				   If Alltrim(R5_CAMPO) $ "X15_TPCONT"
	    				   cTpCont2 := a150Transf(aCOLS[nCnt,nCol])+Subs(cTxt,R5_DE+R5_QUANTOS,nTamTxt-(R5_DE+R5_QUANTOS))
	    			   EndIf	   
    				EndIf
				ELSEIF R5_DEONDE = "RX_COD"
					If VAL(R5_REG) = 1 .And. R5_DEONDE = "RX_CODCHAVE"
						cChaveRX_COD += a150Transf(aCOLS[nCnt,nCol])
					Endif
					cCod := If(R5_DE=1,"",Subs(cCod,1,(R5_DE-1)))+a150Transf(aCOLS[nCnt,nCol])+Subs(cCod,R5_DE+R5_QUANTOS,nTamCod-(R5_DE+R5_QUANTOS))
				ENDIF
			ElseIf R5_usado = " " .And. R5_DEONDE = "RX_CODCHAVE"
				cCod := Left(cChaveRX_COD+Space(nTamCod),nTamCod)
			ElseIf cTip == "15" .and. R5_usado = " " .And. R5_DEONDE = "RX_TXT"
    			If Alltrim(R5_CAMPO) $"X15_PD2"
    			    cTxt := cPD2
   				ElseIf Alltrim(R5_CAMPO) $"X15_TPCON2"
    			    cTxt := Subs(cTxt,1,(R5_DE-1))+cTpCont2
    			ElseIf Alltrim(R5_CAMPO) $"X15_PD3"
    			    cTxt := cPD2
   				ElseIf Alltrim(R5_CAMPO) $"X15_TPCON3"
    			    cTxt := Subs(cTxt,1,(R5_DE-1))+cTpCont2
   				EndIf
			Endif
			dbSkip  ()
		EndDo
		If Len(AllTrim(cTxt+cTip+cCod)) = 0
			Exit
		Endif
		dbSelectArea("SRX")
		RecLock(cAlias,.T.)
		nPos :=  Ascan(aHeader, { |x| "FILIAL" $ x[2] } )
		If nPos > 0
			Replace SRX->RX_FILIAL WITH aCols[nCnt,nPos]
		Else
			Replace SRX->RX_FILIAL WITH cInclFilial
		Endif

		Replace SRX->RX_TIP    WITH cTip
		Replace SRX->RX_COD    WITH cCod
		Replace SRX->RX_TXT    WITH cTxt
		MsUnlock()
		nReg ++
		cTxt := Space(nTamTxt)
		cCod := Space(nTamCod)
		dbSelectArea("SR5")
	Enddo
	//    Endif
Next
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp150LinOk³ Autor ³ J. Ricardo            ³ Data ³ 20.02.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Critica linha digitada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp150LinOk(o)
Local nx,lRet 		:= .T.
Local cChave
Local nCnt 			:= 0    
Local nPosEncerr	:= 0
Local nPosDtEncerr	:= 0 
Local nPosPat		:= 0
Local nPosViAte5	:= 0
Local nPosViAci5	:= 0
Local nPosServPr	:= 0
Local nPosAdmCoz	:= 0
Local nPosRfConv	:= 0
Local nPosRfTran	:= 0
Local nPosCestAl	:= 0
Local nPosAlConv	:= 0
If aCols[n,nUsado+1]  = .F.
	For nx = 1 To Len(aHeader)
		If Empty(aCols[n,nx])
			If aHeader[nx,10] == "S" .And. EMPTY(aCols[n,nx])
            //o:ColPos := nx
				//o:RefreshCurrent()
				Help("GPEA150",1,,aHeader[nx,2])
				lRet := .F.
				Exit
			Endif
		Endif
	Next nx
	If cTip == "15"                                 
		cChave := aCols[n,1]+aCols[n,2]+aCols[n,3]+aCols[n,4]+aCols[n,5]+aCols[n,11]
	    Aeval(aCols,{ |x| If ((cChave == x[1]+x[2]+x[3]+x[4]+x[5]+x[11] .AND. x[Len(x)]==.F.), nCnt++ ,"") })
		If nCnt > 1
			MsgInfo( STR0026 + CRLF ) //"Chave do Registro ja Cadastrada"
			lret := .F.
		Endif
	Elseif cTip == "45"                                 
		nPosEncerr		:= GDFieldPos('X45_CENCER')
		nPosDtEncerr	:= GDFieldPos('X45_DENCER') 
		nPosPat			:= GDFieldPos('X45_PAT') 
		nPosViAte5		:= GDFieldPos('X45_VIATE5') 	
		nPosViAci5		:= GDFieldPos('X45_VIACI5') 			
		nPosServPr		:= GDFieldPos('X45_SERVPR') 					
		nPosAdmCoz		:= GDFieldPos('X45_ADMCOZ') 					
		nPosRfConv		:= GDFieldPos('X45_RFCONV') 
		nPosRfTran		:= GDFieldPos('X45_RFTRAN') 
		nPosCestAl		:= GDFieldPos('X45_CESTAL') 
		nPosAlConv		:= GDFieldPos('X45_ALCONV') 
	    If ( 	( aCols[n , nPosEncerr] == "1" ) .AND. Empty(aCols[n , nPosDtEncerr] ) ) .OR. ;
	    		( ( aCols[n , nPosEncerr] <>  "1" ) .AND. !Empty(aCols[n , nPosDtEncerr] ))
				MsgInfo( STR0029 + CRLF  ) //"Os conteúdos dos campos 'Encerr.Ativ' e 'Dat.Ecerr.' estão incoerentes."
			lret := .F.
		Endif  
	  	If  ( aCols[n , nPosPat] == "1" ) 		.AND.;
	  	 	( Empty( aCols[n , nPosViAte5] ) 	.AND.  Empty( aCols[n , nPosViAci5] )	)	
    		MsgInfo( STR0030 + CRLF  ) //"Os campos referentes ao Programa de  Alimentação do Trabalhador - PAT , 'V.Ate 5 Min.' e 'V.Aci.5 Min.', não foram preenchidos."
			lret := .F.
		Endif   
		If  ( aCols[n , nPosPat] <> "1" ) 	.AND. (	!Empty( aCols[n , nPosViAte5] ) 	.OR. ;
			!Empty( aCols[n , nPosViAci5] ) .OR. 	!Empty( aCols[n , nPosServPr] ) 	.OR. ;
			!Empty( aCols[n , nPosAdmCoz] ) .OR. 	!Empty( aCols[n , nPosRfConv] ) 	.OR. ;
			!Empty( aCols[n , nPosRfTran] ) .OR. 	!Empty( aCols[n , nPosCestAl] ) 	.OR. ;
			!Empty( aCols[n , nPosAlConv] )	)		
    		MsgInfo( STR0031 + CRLF  ) //"Foi informado que a empresa não participa do Programa de  Alimentação do Trabalhador - PAT, mas pelo menos um dos campos referentes a esse programa foi preenchido."		
			lret := .F.
		Endif    		
	Endif		
Endif
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp150TudOk³ Autor ³ J. Ricardo            ³ Data ³ 20.02/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp150TudOk(o)
Local lRetorna  := .T.
Local nLin , nCol
Local nRegistros := 0
Local cString
Local aString := { }
Continua := .F.
AEVAL(aCols, { |x| If(x[nUsado+1]=.F.,++nRegistros,nRegistros) } )
For nLin := 1 To Len(aCols)
	If aCols[nLin,nUsado+1]  = .T.
		Loop
	Endif
	cString := ""
	For nCol = 1 To Len(aHeader)
		If aHeader[nCol,13] == "S"
			cString += aCols[nLin,nCol]
		Endif
	Next
	If Len(cString) > 0
		Aadd(aString,cString)
	Endif
Next
If cTodos # "A" .And. nRegistros > 1
	Help(" ",1,"A150REGUM")
	lRetorna := .F.
Else
	ASORT(aString)
	cString := "!!!!!!!!!!"
	For nLin := 1 To Len(aString)
		If cString = aString[nLin]
			Help(" ",1,"A150CHADUP")
			lRetorna := .F.
			Exit
		Endif
		cString := aString[nLin]
	Next
Endif
Return lRetorna

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³a150Transf³ Autor ³ J. Ricardo            ³ Data ³ 20.02/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function a150Transf(xCampo)
If R5_TIPO = "C"
	cCampo := xCampo
ElseIf R5_TIPO = "N"
	cCampo := Str(xCampo,R5_TAMANHO,R5_DECIMAL)
ElseIf R5_TIPO = "D"
	cCampo := If( empty(xcampo) , DTOC(xCampo), DTOS(xCampo) )
Endif
Return (cCampo)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp150Pes  ³ Autor ³ J. Ricardo            ³ Data ³ 20.02/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp150Pes()
	Local cCampo,oDlg,nOpca:=0
	Local cFil := ""
	Local nChave := 1
	Local dCampo
	Local cOrd
	Local oCbx
	Local nOpt1
	Local nI
	Local nSavReg
	Local nReg
	Local cAlias:= Alias()
	
	Local bSet15		:= { || NIL }
	Local bSet24		:= { || NIL }
	Local aAdvSize		:= {}
	Local aInfoAdvSize	:= {}
	Local aObjSize		:= {}
	Local aObjCoords	:= {}
	
	dbSelectArea(cAlias)
	cCpoFil := PrefixoCpo(cAlias)+"_FILIAL"
	nSavReg := Recno()
	
	dbSeek(cFilial)
	
	If Eof()
	   Help(" ",1,"A000FI")
	   Return 3
	Endif
	
	dbGoTo(nSavReg)
	
	Private aOrd := {}
	nOpt1        := 1
	nMaiorStr    := 0
	
	If cAlias == "SR5"
		cIndice   := STR0019  //"N§ Parametro"
		nMaiorStr := Len(cIndice)
		Aadd(aOrd," "+cIndice)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa Choices dos Campos do Banco de Dados          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cOrd   := aOrd[1]
	cCampo := SPACE(40)

	For ni := 1  To Len(aOrd)
		aOrd[nI] := OemToAnsi(aOrd[nI])
	Next
	
	IF IndexOrd() >= Len(aOrd)
		cOrd := aOrd[Len(aOrd)]
		nOpt1 := Len(aOrd)
	ElseIf IndexOrd() <= 1
		cOrd := aOrd[1]
		nOpt1 := 1
	Else
		cOrd := aOrd[IndexOrd()]
		nOpt1 := IndexOrd()
	Endif
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aAdvSize[5]		:=	420 //horizontal
	aAdvSize[3]		:=	207 // LARGURA
	aAdvSize[4]		:=	50  // ALTURA	
	aAdvSize[6]		:=  100 //Vertical	
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize := MsObjSize( aInfoAdvSize , aObjCoords )
			
	DEFINE MSDIALOG oDlg FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE OemToAnsi(STR0012) OF oMainWnd PIXEL  //"Pesquisa"
		               
		@ aObjSize[1][1]+10,aObjSize[1][2]+10 COMBOBOX oCBX VAR cOrd ITEMS aOrd SIZE 60,44  ON CHANGE (nOpt1:=oCbx:nAt)  OF oDlg PIXEL FONT oDlg:oFont
		
		@ aObjSize[1][1]+10,aObjSize[1][1]+80 MSGET cCampo SIZE 60,10 OF oDlg PIXEL
		
	
		bSet15 := {||nOpca := 1,oDlg:End()}
		bSet24 := {||nOpcA := 0, oDlg:End()}

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 ) CENTERED
	
	If nOpca == 0
		Return 0
	Endif
	nReg := RecNo()
	dbSetOrder(nOpt1)
	
	If cAlias $ "SR5"
		dbSeek(RHTamFilial(xFilial("SR5")) + "X" + AllTrim(cCampo), .T. )
	Endif
	IF Eof()
		Go nReg
		Help(" ",1,"PESQ01")
	EndIF
	lRefresh := .T.

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fVerifDataºAutor  ³Andreia dos Santos  º Data ³  02/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verificar a existencia de Identificadores de Calculo       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fVerifData()

Local lRet 	:= .T.
Local cAnoMes := substr(alltrim(str(year(dDatabase))),1,2)+aCols[n,GDFieldPos('X15_AA1')]+ aCols[n,GDFieldPos('X15_MM1')] 
Local dDtRef  := CtoD("01/"+aCols[n,GDFieldPos('X15_MM1')]+"/"+ aCols[n,GDFieldPos('X15_AA1')])

if len(alltrim(cAnoMes))==6
	If cAnoMes < getmv("MV_FOLMES")
	   AVISO("",STR0022,{"Ok"} ) //""#"A Data que esta sendo alterada ja esta fechada"
	   lRet := .f.
	EndIf	   
EndIf

if lRet
	fDelRegSRZ(1,"1",dDtRef)
Endif
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fValMesanoºAutor  ³Andreia dos Santos  º Data ³  04/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida se a filial, mes ou ano podem ser alterados. So podeº±±
±±º          ³rao sofrer alteracoes se a linha estiver sendo incluida.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºparametros³ exp1 => Valor da variavel de memoria                       º±±
±±º          ³ exp2 => indica qual campo esta sendo editado               º±±
±±º          ³          1 = Filial                                        º±±
±±º          ³          2 = Mes                                           º±±
±±º          ³          3 = Ano                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
function fValMesano(cConteudo,cTipo)
Local lRet := .T.

if n <= nTotLinhas 
	if cTipo =="1"  // Filial
		if !empty(aCols[n,GDFieldPos('X15_EMPRE1')]) .and. (aCols[n,GDFieldPos('X15_EMPRE1')]<> cConteudo)
		    AVISO(STR0024,STR0023,{"Ok"} ) //	""#"Filial, Mes e Ano nao podem ser alterados
			lRet := .F.
		Endif	
	Elseif cTipo =="2"  // Mes
		if !empty(aCols[n,GDFieldPos('X15_MM1')]) .and. (aCols[n,GDFieldPos('X15_MM1')]<> cConteudo)
		    AVISO(STR0024,STR0023,{"Ok"} ) //	""#"Filial, Mes e Ano nao podem ser alterados
			lRet := .F.
		Endif	
	Elseif cTipo =="3" //Ano
		if !empty(aCols[n,GDFieldPos('X15_AA1')]) .and. (aCols[n,GDFieldPos('X15_AA1')]<> cConteudo)
		    AVISO(STR0024,STR0023,{"Ok"} ) //	"Atencao"#"Filial, Mes e Ano nao podem ser alterados
			lRet := .F.
		Endif	
	Endif
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³f150del   ºAutor  ³Microsiga           º Data ³  04/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se a linha pode ser deletada.                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function f150del()
Local lret := .T.
Local cAnoMes := ""

If substr(aHeader[1,2],1,3)=="X15"
	cAnoMes := substr(alltrim(str(year(dDatabase))),1,2)+aCols[n,GDFieldPos('X15_AA1')]+ aCols[n,GDFieldPos('X15_MM1')] 	
    if len(alltrim(cAnoMes))==6
		if cAnoMes < getmv("MV_FOLMES")
		   AVISO("",STR0022,{"Ok"} ) //"Atencao"#"A Data que esta sendo alterada ja esta fechada"
		   lRet := .f.
		EndIf            
	EndIf	
EndIf	
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fCalcVal  ºAutor  ³Microsiga           º Data ³  04/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ A partir da base de calculo e do percentual, retorna o     º±±
±±º          ³ valor calculado.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ Exp1 => Valor da base de calculo                           º±±
±±º          ³ Exp2 => Percentual                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function fCalcVal(nBase,nPerc)
Local nValor := 0

nBase := if(nBase==nil,aCols[n,GDFieldPos('X15_BASE')],nBase)
nPerc := if(nPerc==nil,aCols[n,GDFieldPos('X15_PERC')],nPerc)

If nBase > 0 .and. nPerc > 0 
	nValor := round(nBase*nPerc/100,2)
	aCols[n,GDFieldPos('X15_VALOR')] := nValor
EndIF

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³CompStr   ºAutor  ³Microsiga           º Data ³  10/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Compacta o codigo do Centro de Custo e da Verba p/ 2 bytes º±±
±±º          ³ cada.                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CompStr(nLin)
Local i
Local nK1 := nK2 := nK3 := nK4 := 0
Local cSTr

cStr := aCols[nLin,GDFieldPos('X15_CC')]+aCols[nLin,GDFieldPos('X15_PD')]

For i := 1 To 6
	nK1 += ASC(Substr(cStr,i,1)) * i
Next i

For i := 7 To 12
	nK2 += ASC(Substr(cStr,i,1)) * i
Next i

For i := 13 To 18
	nK3 += ASC(Substr(cStr,i,1)) * i
Next i

For i := 19 To 23
	nK4 += ASC(Substr(cStr,i,1)) * i
Next i

Return CHR(nK1)+CHR(nK2)+CHR(nK3)+CHR(nK4)
                                            


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA150   ºAutor  ³Microsiga           º Data ³  09/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³fValAno(cCpoVal,cTipo)                                      º±±
±±º          ³cCpoVal - Campo que devera ser validado                     º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fChkAno(cCpoVal)

Local lValido	:= .T.

//-- Ano deve conter 4 digitos 
lValido := If( !Empty(cCpoVal) .and. " " $ cCpoVal , .F., .T.)

If !(lValido)
	MsgInfo(oemtoAnsi(STR0025)+ CRLF+ "Ex.:  2002 ",oemtoansi(STR0024))   //--O campo Ano deve possuir o formato AAAA"
	Return lValido
EndIf

Return lValido


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³|Convert15ºAutor  ³Microsiga           º Data ³  09/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Coverte o parametro 15 gravado com codigo compactado		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Convert15()

Local cAliasSRX := "SRX"
Local cTxt1		:= ""
Local lAchou	:= .F.
Local aSrx		:= {}
Local n
Local lCC		:= .F.
Local lTpCont	:= .F.
Local lAs400 	:= ExeInAs400()
#IFDEF TOP
    Local aStru := (cAliasSRX)->( dbStruct() )
	Local cQuery 	:= ""
	Local lQuery	:= .F.
	Local ni 
	If !lAs400
		dbSelectArea(cAliasSRX)
		dbCloseArea()               
		cQuery := "SELECT "
		For ni:= 1 to Len(aStru)
		    cQuery += aStru[ni,1] + ", "
		Next
		cQuery += "R_E_C_N_O_ RECNO FROM "+  RetSqlName("SRX")+ " WHERE RX_TIP = '15' ORDER BY RX_FILIAL,RX_TIP,RX_COD"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSRX,.T.,.T.)
		lQuery	:= .T.
	Else
		dbSelectArea(cAliasSRX)
		dbSetOrder(1)
		dbSeek(xfilial(cAliasSRX) + "15")
	EndIf	
#ELSE
	dbSelectArea(cAliasSRX)
	dbSetOrder(1)
	dbSeek(xfilial(cAliasSRX) + "15")
#ENDIF

dbSelectArea(cAliasSRX)
While !Eof() .and. RX_TIP = "15"

	IF Subs(RX_COD,17,4) <> "ZZZZ"
	   lCC		:= .T.
	Endif

	IF Subs(RX_TXT,55,1) == " "
	   lTpCont	:= .T.
	Endif
	
	If !lCC .And. !lTpCont
	   Exit
	Endif

    #IFDEF TOP
    	If !lAs400
			Aadd(aSrx,{ RX_FILIAL ,RX_TIP , RX_COD , RX_TXT,RECNO })
		Else
			Aadd(aSrx,{ RX_FILIAL ,RX_TIP , RX_COD , RX_TXT,RECNO()})
		EndIf
	#ELSE
		Aadd(aSrx,{ RX_FILIAL ,RX_TIP , RX_COD , RX_TXT,RECNO()})
	#ENDIF
	dbSkip()
Enddo

If Len(aSrx) > 0 .And. lCC
	For n:= 1 to Len(aSrx)
		If Subs(aSrx[n,3],11,1) == "1"
	   		cTxt1 := Subs(aSrx[n,4],1,23)
		Endif
		If Subs(aSrx[n,3]  ,11,1) == "2"
	   		aSrx[n,4] := cTxt1 +  Subs(aSrx[n,4],1,31) + space(6)
		Endif
		aSrx[n,3] := Subs(aSrx[n,3],1,6)+"ZZZZ"+Subs(aSrx[n,3],11,1)
	Next n	
Endif	

If Len(aSrx) > 0 .And. lTpCont
	For n:= 1 to Len(aSrx)
		If Subs(aSrx[n,4],55,1) == " "
	   		aSrx[n,4] := substr(aSrx[n,4],1,54)+"1" + space(5)
		Endif
	Next n	
Endif	

If ( lQuery )
	dbSelectARea(cAliasSRX)
	dbCloseArea()
	dbSelectArea("SRX")
EndIf

If Len(aSrx) > 0 .And. ( lCC .Or. lTpCont )

	For n:=1 to Len(aSrx)
	
		dbGoto(aSrx[n,5])
		Reclock("SRX",.F.)
		
		If lCC
			SRX->RX_COD := aSrx[n,3]
			SRX->RX_TXT := aSrx[n,4]
		ElseIf lTpCont
			SRX->RX_TXT := aSrx[n,4]
		Endif
		
		MsUnlock()
	Next n	
Endif	

If SR5->( dbSeek(RHTamFilial(xFilial("SR5")) + "X15" + "01") )
	dbSelectArea("SR5")
	
	While !Eof() .AND.;
			R5_FILIAL == RHTamFilial(xFilial("SR5")) .AND.;
			R5_ARQUIVO == "X15"

		If AllTrim(SR5->R5_CAMPO) $ "X15_CTR1/X15_CTR2"
			RecLock("SR5",.F.)
			SR5->R5_RELACAO := '"ZZZZ"'
			MsUnlock()
		Endif          
		
		If ALLTRIM(SR5->R5_CAMPO) $ "X15_RECDED"
		    IF SR5->R5_ORDEM <> "19" .OR. alltrim(SR5->R5_VALID) <> 'fVerifData() .And. PERTENCE("RD")'
		    	RecLock("SR5",.F.)
				SR5->R5_DE			:= 24
				SR5->R5_ORDEM		:= "19"  //17
				SR5->R5_TIPO	    := "C"
				SR5->R5_VALID		:= 'fVerifData() .And. PERTENCE("RD")'
				MsUnlock()
				SR5->(dbSeek(RHTamFilial(xFilial("SR5")) + "X15" + "02" + "16"))
			EndIf	
		Endif

		If ALLTRIM(SR5->R5_CAMPO) $ "X15_OBS"
			RecLock("SR5",.F.)
			SR5->R5_ORDEM 		:= "20"    //18
			SR5->R5_POSICAO    	:= "10"  
			SR5->R5_DE			:= 25
			SR5->R5_QUANTOS		:= 30
			MsUnlock()
		Endif
		If SR5->R5_CAMPO = "X15_CC2"
			lAchou := .T.
		Endif	
		dbSelectArea("SR5")
		dbSkip()
	Enddo	 

	If ! lAchou
		RecLock("SR5",.T.)
		SR5->R5_FILIAL 	:= xFilial("SR5")
		SR5->R5_ARQUIVO := "X15"
		SR5->R5_CAMPO	:= "X15_CC2"
		SR5->R5_ORDEM	:= "17"
		SR5->R5_POSICAO	:= ""
		SR5->R5_TIPO	:= "C"
		SR5->R5_TAMANHO := 20
		SR5->R5_REG		:= "02"
		SR5->R5_DEONDE	:= "RX_TXT"
		SR5->R5_DE		:= 1
		SR5->R5_QUANTOS	:= 20
		SR5->R5_TITULO	:= "C.DE CUSTO"
		SR5->R5_DESCRIC	:= "CENTRO DE CUSTO"
		SR5->R5_PICTURE	:= "@!"
		SR5->R5_VALID	:= "FVERIFDATA"
		SR5->R5_USADO	:= " "
		MsUnLock()

		RecLock("SR5",.T.)
		
		SR5->R5_FILIAL 	:= xFilial("SR5")
		SR5->R5_ARQUIVO := "X15"
		SR5->R5_CAMPO	:= "X15_PD2"
		SR5->R5_ORDEM	:= "18"
		SR5->R5_POSICAO	:= ""
		SR5->R5_TIPO	:= "C"
		SR5->R5_TAMANHO := 03
		SR5->R5_REG		:= "02"
		SR5->R5_DEONDE	:= "RX_TXT"
		SR5->R5_DE		:= 21
		SR5->R5_QUANTOS	:= 3
		SR5->R5_TITULO	:= "VERBA"
		SR5->R5_DESCRIC	:= "VERBA"
		SR5->R5_PICTURE	:= "@!"
		SR5->R5_VALID	:= ""
		SR5->R5_USADO	:= " "
		MsUnLock()   
		
	Endif

EndIf        
dbSelectArea("SRX")  
dbSetOrder(1)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fCarrega15ºAutor  ³Microsiga           º Data ³  09/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega os dados do parametro 15 no aCols e o indexa        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fCarrega15(nRegistros,nItens,nOpcx)

Local aSRX := {}    
Local aArea:= GetArea()
Local nReg := 0
Local nCnt := 0
/*-------------------------
| Estrutura do array aSRX  |
| 1 - Chave1               |
| 2 - RX_TIP               |
| 3 - RX_COD               |
| 4 - RX_TXT               |
 -------------------------*/

SRX->(dbSetOrder(2))                                 
SRX->( dbSeek("15"))

While SRX->(!Eof()) .And. SRX->RX_TIP = "15"
	
	AADD(aSRX,{ substr(SRX->RX_COD,1,16)+substr(SRX->RX_TXT,1,23)+substr(SRX->RX_TXT,55,1)+substr(SRX->RX_COD,21,1), SRX->RX_TIP, SRX->RX_COD, SRX->RX_TXT})
	
	SRX->(dbSkip())
EndDo

Asort( aSRX ,,, { |x,y| x[2]+x[1] < y[2]+y[1] } )
nX := 1
While nX <= len(aSRX)
	nCnt ++
	If nCnt > Len(aCols)
		lRepara := .F.
		Help(" ",1,"A150REPARA")
		Exit
	Endif

	For nReg := 1 to nRegistros
		SR5->(dbSeek( RHTamFilial(xFilial("SR5")) + "X15" + STRZERO(nReg,2) ))
		
		While SR5->(!EOF()) .And. ( SR5->R5_ARQUIVO = "X15") .And. VAL(SR5->R5_REG) <= nReg
			IF SR5->R5_USADO != " " .And. cNivel >= Val( SR5->R5_NIVEL )
				nUsar := VAL(SR5->R5_POSICAO)
				nItens ++

				IF Alltrim(SR5->R5_DEONDE) $ "RX_CODCHAVE/RX_COD"
					cDeOnde := aSRX[nx,3] //"RX_COD"
				ElseIf	Alltrim(SR5->R5_DEONDE) $ "RX_TXT"
					cDeOnde := aSRX[nx,4] //"RX_TXT
				Endif
	
				If SR5->R5_TIPO = "C"
					aCOLS[nCnt,nUsar] := Subs(cDeOnde,SR5->R5_DE,SR5->R5_QUANTOS)
				ElseIf SR5->R5_TIPO = "N"
					aCOLS[nCnt,nUsar] := VAL(Subs(cDeOnde,SR5->R5_DE,SR5->R5_QUANTOS))
				ElseIf SR5->R5_TIPO = "D"
					aCOLS[nCnt,nUsar] := if( "/" $ subs(cDeOnde,SR5->R5_DE,SR5->R5_QUANTOS), CTOD((Subs(cDeOnde,SR5->R5_DE,SR5->R5_QUANTOS)),"DDMMYY"),StoD((SubStr( cDeOnde,SR5->R5_DE,SR5->R5_QUANTOS )),"DDMMYY" ) )
				Endif
			Endif   
			SR5->(dbSkip())
		EndDo
		If nOpcx == 4 
		    aCOLS[nCnt][nUsado+1] := .F.
		EndIf		    
        nX ++
    Next
EndDo

RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA150   ºAutor  ³Microsiga           º Data ³  10/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function F150Dele()
	Local lAchou := .F.
	Local cCodigo := ""
	Local cTexto  := ""
	Local cCodAnt := ""
	Local cMat    := ""
	Local nPos    := 0
	
	dbSelectArea("SRX")
	dbSetOrder(2)
	dbSeek( cTip )
	While !EOF() .And. RX_TIP = cTip
		If SRX->RX_TIP = "22"
			cCodigo := SubStr(SRX->RX_COD,13,2)
			cTexto  += cCodigo + "*"
			nPos    := 2
		ElseIf SRX->RX_TIP = "26"
			cCodigo := SubStr(SRX->RX_COD,13,2)
			cTexto += cCodigo + "*"
			nPos   := 3
		ElseIf SRX->RX_TIP = "39"
			If cCodAnt #  SubStr(SRX->RX_COD,13,2)
				cCodigo := SubStr(SRX->RX_COD,13,2)
				cTexto  += cCodigo + "*"
				nPos    := 4
			Endif
		ElseIf SRX->RX_TIP = "58"
			If cCodAnt #  SubStr(SRX->RX_COD,13,2)
				cCodigo := SubStr(SRX->RX_COD,13,2)
				cTexto  += cCodigo + "*"
				nPos    := 5
			Endif
		Endif
		cCodAnt := SubStr(SRX->RX_COD,13,2)
		dbSkip()
	EndDo
	cNom := Alias()
	nInd := IndexOrd()
	
	If cTip $ '22/26/39/58'	
		dbSelectArea("SRA")
		dbSetOrder(1)
		DbGoTop()
		While !EOF()
			If SRA->RA_SITFOLH $ " *A*F*T"
				If nPos == 1 .And. SRA->RA_SINDICA $ cTexto
					cMat   := SRA->RA_MAT + STR0013  //"  CAMPO SINDICATO"
					lAchou := .T.
					Exit
				Endif
				If nPos == 2 .And. SRA->RA_ASMEDIC $ cTexto
					cMat   := SRA->RA_MAT + STR0014  //"  CAMPO ASS. MDICA"
					lAchou := .T.
					Exit
				Endif
				If nPos == 3 .And. SRA->RA_VALEREF $ cTexto
					cMat   := SRA->RA_MAT + STR0015  //"  CAMPO VALE REFEI€O"
					lAchou := .T.
					Exit
				Endif
				If nPos == 4 .And. SRA->RA_SEGUROV $ cTexto
					cMat   := SRA->RA_MAT + STR0016  //"  CAMPO SEGURO VIDA"
					lAchou := .T.
					Exit
				Endif
				If nPos == 5 .And. SRA->RA_ASMEDIC $ cTexto
					cMat   := SRA->RA_MAT + STR0017  //"  CAMPO ASS. MDICA (2)"
					lAchou := .T.
					Exit
				Endif
				Endif
			dbSkip()
		EndDo
	
		dbSelectArea(cNom)
		dbSetOrder(nInd)
	Endif
	
	If lAchou == .F.
		dbSelectArea("SRX")
		dbSetOrder(2)
		nCnt := 0
		dbSeek( cTip )
		While !Eof() .And. RX_TIP = cTip
			RecLock("SRX",.F.,.T.)
			nCnt ++
			dbDelete()
			MsUnlock()
			dbSkip()
		Enddo
	Else
		HELP(" ",1,"EXISTEPAR",,STR0018+cMat,4,2)  //"Matricula : "
	Endif
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fValidMes ºAutor  ³Microsiga           º Data ³  05/12/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fValidMes(cMesInf)
Local lRet := .F.

If (Val(cMesInf) >=1 .AND. Val(cMesInf) <=13) .Or. Val(cMesInf) == 99
	lRet := .T.
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fInsArq45 ºAutor  ³Mauricio MR         º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Insere novo registro do Parametro "45" no SR5			  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function fInsArq45(cFil, aAliasReg)
Local aCposchave	:= {}
Local aNewCpos		:= {}  
Local lRet			:= .F.
Local nPosElem		:= 0 
Local nPosCampo		:= SR5->(FieldPos("R5_CAMPO")) 
Local nPosDeOnde	:= SR5->(FieldPos("R5_DEONDE"))
Local nPosF3		:= SR5->(FieldPos("R5_F3")) 
Local nPosValid		:= SR5->(FieldPos("R5_VALID"))
Local nPosRelacao	:= SR5->(FieldPos("R5_RELACAO"))
//-- Verifica se a estrutura para o grupo "X45" ainda nao foi modificada
If SR5->(Dbseek(RHTamFilial(cFil) + "X450104"))
   If ALLTRIM(UPPER(SR5->(R5_CAMPO))) ==  "X45_COD1"
		//-- Carrega todos os Registros do SR5 para o grupo "X45"
		fLoadCpos("SR5", RHTamFilial(cFil) + "X45", {||SR5->R5_ARQUIVO == "X45"} , @aAliasReg) 
		//-- Troca valor da coluna F3 para o campo Empre1
		fTrocaValor(aAliasReg, "X45_EMPRE1", nPosCampo, nPosValid,"Gpea150VFil(M->X45_EMPRE1)" )
		//-- Troca valor da coluna F3 para o campo Empre1
		fTrocaValor(aAliasReg, "X45_EMPRE1", nPosCampo, nPosF3,"XM0")	
		//-- Troca valor da coluna Relacao para o campo DENCER ('Data de Encerramento')
		fTrocaValor(aAliasReg, "X45_DENCER", nPosCampo, nPosRelacao,'Ctod("//")' )
		If Len(aAliasReg) > 0                                                                                    
		    //-- Procura pelo campo que ocupa a posicao do novo elemento
			nPosElem:=Ascan(aAliasReg,{|x| Alltrim(Upper(X[1, nPosCampo ] )) ==   "X45_COD1" } )  
			//-- Configura as informacoes do novo elemento  
			//            /Fil     	/arq  /cpo      /ord 	/pos 	 /tp	/tam	/deci	/reg  	/deonde    		/de		/qtos	/titulo      		/descricao       			/pict     	/ valid      					/usado	/rela	/f3	/niv 	/reserv 	/chek 	/chave
			aNewCpos:= { {cFil,	"X45","X45_AA1"		,"04"	,"02"	,"C"	,4		,0		,"01"	,"RX_CODCHAVE"	,3		,4		,"Ano"				,"Ano da Tabela"			,"9999"		,"Gpea150VAno(M->X45_AA1)"	,"X"	,""		,""	,"0"	,"S"		,""		,"S"	},;
						 {cFil,	"X45","X45_EXERAT"	,"16"	,"12"	,"C"	,1		,0		,"01"	,"RX_TXT"		,49		,1		,"Exerceu.Ativ."	,"Exerceu Atividade Ano"	,"9"		,"Pertence(' 12')"				,"X"	,""		,""	,"0"	,""			,""		,""     };
					   }	
		
			//-- Aumenta a Dimensao do array de registros para acomodar os novos  elementos
			aSize(aAliasReg, Len(aAliasReg) + Len( aNewCpos ) )
			//-- Inclui elemento vazio na posicao reservada
			aIns(aAliasReg,nPosElem) 
			//-- Inclui elemento vazio na posicao reservada
			aIns(aAliasReg,Len(aAliasReg)) 
			//-- Adiciona o campo chave "AA1" e informa registro "0" pois sera incluido  
			aAliasReg[ nPosElem ]:= {aClone(aNewCpos[ 1 ]), 0 }  
			//-- Adiciona o campo chave "EXERAT" e informa registro "0" pois sera incluido
			aAliasReg[ Len(aAliasReg)]:= {aClone(aNewCpos[ 2 ]), 0 }   
			//-- Copia os campos chaves para posterior inclusao de novo registro (R5_REG)
		    //	 fCopChaveSR5(@aCposChave, @aAliasReg,  {|x| ALLTRIM( UPPER( SUBSTR( x[1, nPosDeOnde ], 1, 6 ) ) ) $ "RX_COD"  })    
			//-- Adiciona os campos chaves no final do array
		    //	 Aeval(aCposChave, {|x| Aadd(aAliasReg, x )} )
	        //-- Reordena o grupo em funcao da modificacao realizada
			fReOrdSR5(@aAliasReg)
		    lRet:= .T.
		Endif	
	Endif	
Endif	
Return(lRet)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fLoadCpos ºAutor  ³Mauricio MR         º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega todos os registro de um alias conforme a chave de  º±±
±±º          ³ busca                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fTrocaValor(aAliasReg, cCampo, nPosCpo, nPosValor, xNovoValor)            
Local nPos

If !Empty( nPos:= Ascan( aAliasReg, {|x| Upper(Alltrim( x[1, nPosCpo] ) ) == cCampo } ) )
	aAliasReg[nPos,1,nPosValor] := xNovoValor
Endif
Return ( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fLoadCpos ºAutor  ³Mauricio MR         º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega todos os registro de um alias conforme a chave de  º±±
±±º          ³ busca                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fLoadCpos(cAlias, cChave, bCond, aAliasReg)                
Local nX          

Local aAliasLinha
Local lRet			:= .F.	
nLenCpos			:= (cAlias)->( Fcount() )

//Posiciona na Chave de Pesquisa
If (cAlias)->( dbSeek(cChave) )
   //--Conforme a condicao
   While (cAlias)->( !EOF() .AND. Eval(bCond) )
         aAliasLinha:={}
         //-- Obtem todos os campos para cada registro
         For nX := 1 To nLenCpos
             (cAlias)->( AADD( aAliasLinha, FieldGet( nX ) ) )
         Next nX 
         
         AADD( aAliasReg, {aAliasLinha, (cAlias)->(Recno()) } )   
         (cAlias)->(Dbskip())
   End While 
   lRet:= !Empty(aAliasReg)
Endif  
Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fCopChaveSR5ºAutor  ³Mauricio MR       º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Copia Campos para Posterior Replicacao					  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
/*
Static Function fCopChaveSR5(aCposChave, aAliasReg, bCond)
Local cConteudo		:= ""
Local cReg			:= ""
Local lRet			:= .T.
Local nLenAliasReg	:= Len(aAliasReg)
Local nPoschave    
Local nPosCampo		:= SR5->(FieldPos("R5_CAMPO"))  
Local nPosReg		:= SR5->(FieldPos("R5_REG"))                
Local nPosPosicao	:= SR5->(FieldPos("R5_POSICAO"))
Local nPosUsado		:= SR5->(FieldPos("R5_USADO"))
Local nPosValid		:= SR5->(FieldPos("R5_VALID"))
Local nPosF3		:= SR5->(FieldPos("R5_F3"))
Local nX
                                                                                    
//-- Calcula o novo Reg
cReg				:= ALLTRIM(STR(Val(aAliasReg[ Len(aAliasReg), 1, nPosReg ])+1))

//-- Posiciona no primeiro Registro que atende a condicao de selecao de campos chaves repassados em cCond
If !Empty( nPosChave:=Ascan(aAliasReg, bCond ) )
	For nX:=nPosChave   to nLenAliasReg
		If !Eval(bCond, aAliasReg[nX] )
		   Exit
		Endif
		aAux				 	:= Aclone( aAliasReg[nX] )	 
		cConteudo			 	:= ALLTRIM( UPPER( aAux[1, nPosCampo ] ) )  
		cConteudo				:= Left(cConteudo, Len(cConteudo) - 1 )
		//-- Altera o sufixo numerico do campo com o ultimo registro salvo + 1   (Ex. R
		aAux[1, nPosCampo]	 	:= cConteudo + cReg  

		//-- Altera o numero do registro
		aAux[1, nPosReg]	 	:= StrZero(VAl(cReg),2)  		
		//-- Campos chaves copiados nao tem Posicao definida (somente a primeira ocorrencia)
		aAux[1, nPosPosicao]	:= SPACE(1)  
		//-- Campos chaves copiados nao tem Validacao  (somente a primeira ocorrencia)
		aAux[1, nPosValid]		:= SPACE(1)  				
		//-- Campos chaves copiados nao tem F3  (somente a primeira ocorrencia)
		aAux[1, nPosF3]		:= SPACE(1)  	
		//-- Campos chaves copiados nao devem ser visualizados  (somente a primeira ocorrencia)
		aAux[1, nPosUsado] := Space(1)
		//-- Zera registro pois sera incluido 	
		aAux[2]				 	:= 0     
		
		//-- Adiciona o novo registro ao grupo de registros
		AADD(aCposChave, aAux)
	Next
Else
	lRet:= .F.
Endif	    

Return( lRet )
*/				

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gpea150VAno ºAutor  ³Mauricio MR       º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Consiste alteracao de campos chaves Filial e Ano.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gpea150VAno(xConteudo)
Local lRet:= .T.

//-- Verifica se trata-se de registros antigos

/* Deixamos de consistir a alteracao de ano para manter legado
If n<= nTotlinhas
	If !Empty(aCols[n,GDFieldPos('X45_AA1')]) .and. (aCols[n,GDFieldPos('X45_AA1')]<> xConteudo)
	    AVISO(STR0024,STR0027,{"Ok"} ) //	"Atencao"#"Filial e Ano nao podem ser alterados para registros já gravados"
		lRet := .F.
	Endif	
Endif  
*/

If lRet
	lRet:=( Val( xConteudo ) > 0 )
Endif	

Return ( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gpea150VAno ºAutor  ³Mauricio MR       º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Consiste alteracao de campos chaves Filial e Ano.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gpea150VFil(xConteudo)
Local lRet:= .T.

xConteudo:= Alltrim( xConteudo )
//-- Verifica se Filial está entre as filiais possíveis
Begin Sequence
	//-- Se os valores da RAIS nao serao compartilhados
	If !Empty(xConteudo) 
		If !( lRet:=!Empty( Ascan(aEmpresas,{|x| Alltrim( x ) == cEmpAnt+xConteudo } ) ) )
			AVISO(STR0024,STR0028,{"Ok"} ) //	"Atencao"#"Filial inválida." 
			Break
		Endif	
	Endif
			
	//-- Verifica se trata-se de registros antigos
	If n<= nTotlinhas
		If !Empty(aCols[n,GDFieldPos('X45_EMPRE1')]) .and. (aCols[n,GDFieldPos('X45_EMPRE1')]<> xConteudo)
		    AVISO(STR0024,STR0027,{"Ok"} ) //	"Atencao"#"Filial e Ano nao podem ser alterados para registros já gravados"
			lRet := .F.
		Endif	
	Endif  
End

Return ( lRet )

                                                                                                                      

//--------------------------------------------------------------------------------------------------------------------
// Atualizacao de dicionario 
//--------------------------------------------------------------------------------------------------------------------

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fAltSr5   ³ Autor ³ R.H.                  ³ Data ³ 02.03.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Alterar SIGAGPE.DBF e SR5 para novos Parametros             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fAltSr5()
Local aArea := GetArea()
Local aSr5	:= {}
Local cValidMes
Local nx
Local aChave := {}

dbSelectArea("SR5")
dbSetOrder(1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Altera conteudo do campo R5_VALID - GPS    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SR5->( dbSeek(RHTamFilial(xFilial("SR5")) + "X15" + "01" + "05") )
	cValidMes := "fValMesano(M->X15_MM1,'2') .And. fValidMes(M->X15_MM1)"
	If SR5->R5_VALID # cValidMes
		RecLock("SR5",.F.)
		SR5->R5_VALID := cValidMes
	 	MsUnlock()
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Altera o Valid do centro de custo da GPS   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SR5->( dbSeek(RHTamFilial(xFilial("SR5")) + "X15" + "01" + "08") )
	cValidMes := "fVerifData() .And. CTB105CC()"
	If SR5->R5_VALID # cValidMes
		RecLock("SR5",.F.)
		SR5->R5_VALID := cValidMes
	 	MsUnlock()
	EndIf
EndIf

If SR5->( !dbSeek(RHTamFilial(xFilial("SR5")) + "X15" + "0113") )
	aSR5 := {}
	//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo          /descricao          /pict             / valid /usado/rela/f3/niv /reserv /chek /chave
	Aadd(aSR5,{"X15","X15_TPCONT","13" ,"11","C",01,0  ,"01","RX_TXT"     ,55,01,"Tp.Contrato" ,"Tipo de Contrato"    ,"9"                ,"pertence('12')" ,"X"  ,""  ,"","0", "S"  ,"" ,"S"})
	Aadd(aSR5,{"X15","X15_TPCON2","21" ,""  ,"C",01,0  ,"02","RX_TXT"     ,55,01,"Tp.Contrato" ,"Tipo de Contrato"    ,"9"                ,"               ",""   ,""  ,"","0", ""   ,"" ,"S"})
	For nx:=1 to Len(aSr5)
		RecLock("SR5",.T.,.T.)
	 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
		SR5->R5_CAMPO    	:= aSr5[nx,02]
		SR5->R5_ORDEM    	:= aSr5[nx,03]
		SR5->R5_POSICAO  	:= aSr5[nx,04]
		SR5->R5_TIPO     	:= aSr5[nx,05]
		SR5->R5_TAMANHO  	:= aSr5[nx,06]
		SR5->R5_DECIMAL  	:= aSr5[nx,07]
		SR5->R5_REG		  	:= aSr5[nx,08]
		SR5->R5_DEONDE	  	:= aSr5[nx,09]
		SR5->R5_DE        	:= aSr5[nx,10]
		SR5->R5_QUANTOS	  	:= aSr5[nx,11]
		SR5->R5_TITULO	  	:= aSr5[nx,12]
		SR5->R5_DESCRIC		:= aSr5[nx,13]
		SR5->R5_PICTURE		:= aSr5[nx,14]
		SR5->R5_VALID		:= aSr5[nx,15]
		SR5->R5_USADO		:= aSr5[nx,16]
		SR5->R5_RELACAO		:= aSr5[nx,17]
		SR5->R5_F3			:= aSr5[nx,18]
		SR5->R5_NIVEL		:= aSr5[nx,19]
		SR5->R5_RESERV  	:= aSr5[nx,20]
		SR5->R5_CHECK		:= aSr5[nx,21]
		SR5->R5_CHAVE		:= aSr5[nx,22]
	 	MsUnlock()
	Next nX
Endif

If SR5->( !dbSeek(RHTamFilial(xFilial("SR5")) + "X15" + "0322") )
	aSR5 := {}
	//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo          /descricao          /pict     / valid   /usado/rela    /f3/niv /reserv /chek /chave
	Aadd(aSR5,{"X15","X15_EMPRE3","22" ,""  ,"C",12 ,0  ,"03","RX_CODCHAVE",01,12  ,"Filial"         ,"Filial"            ,"@!"  ,""          ,"" ,""      ,"","0" ,"","","S"})
	Aadd(aSR5,{"X15","X15_AA3"   ,"23" ,""  ,"C",02 ,0  ,"03","RX_CODCHAVE",13,02  ,"Ano"            ,"Ano da Tabela"     ,"9999",""          ,"" ,""      ,"","0","","","S"})
	Aadd(aSR5,{"X15","X15_MM3"   ,"24" ,""  ,"C",02 ,0  ,"03","RX_CODCHAVE",15,02  ,"Mes"            ,"Mes da Tabela"     ,"99"  ,""          ,"" ,""      ,"","0","","","S"})
	Aadd(aSR5,{"X15","X15_CTR3"  ,"25" ,""  ,"F",04 ,0  ,"03","RX_COD"     ,17,04  ,"Fixo"           ,"Codigo do CC+Verba","XXXX",""          ,"" ,"'ZZZZ'","","0","","","S"})
	Aadd(aSR5,{"X15","X15_COD3"  ,"26" ,""  ,"F",01 ,0  ,"03","RX_COD"     ,21,01  ,"Fixo"           ,"Numero do Registro","9"   ,""          ,"" ,"'3'"   ,"","0","","",""})
	Aadd(aSR5,{"X15","X15_CC3"   ,"27" ,""  ,"C",20 ,0  ,"03","RX_TXT"     ,01,20  ,"C.DE CUSTO"     ,"CENTRO DE CUSTO"   ,"@!"  ,"FVERIFDATA","" ,""      ,"","","","",""})
	Aadd(aSR5,{"X15","X15_PD3"   ,"28" ,""  ,"C",03 ,0  ,"03","RX_TXT"     ,21,03  ,"VERBA"          ,"VERBA"             ,"@!"  ,""          ,"" ,""      ,"","","","",""})
	Aadd(aSR5,{"X15","X15_TPCON3","29" ,""  ,"C",01 ,0  ,"03","RX_TXT"     ,55,01  ,"Tp.Contrato"    ,"Tipo de Contrato"  ,"9"   ,""          ,"" ,""      ,"","0","","","S"})
	Aadd(aSR5,{"X15","X15_CMPINM","30" ,"12","C",02 ,0  ,"03","RX_TXT"     ,36,02  ,"Comp.Ini(MM)"   ,"Mes Compensac. Ini","99"  ,""          ,"X",""      ,"","0","","",""})
	Aadd(aSR5,{"X15","X15_CMPINA","31" ,"13","C",04 ,0  ,"03","RX_TXT"     ,38,04  ,"Cmp.Ini(Ano)"   ,"Ano Compensac. Ini","9999",""          ,"X",""      ,"","0","","",""})
	Aadd(aSR5,{"X15","X15_CMPFIM","32" ,"14","C",02 ,0  ,"03","RX_TXT"     ,42,02  ,"Comp.Fim(MM)"   ,"Mes Compensac. Fim","99"  ,""          ,"X",""      ,"","0","","",""})
	Aadd(aSR5,{"X15","X15_CMPFIA","33" ,"15","C",04 ,0  ,"03","RX_TXT"     ,44,04  ,"Cmp.Fim(Ano)"   ,"Ano Compensac. Fim","9999",""          ,"X",""      ,"","0","","",""})

	For nx:=1 to Len(aSr5)
		RecLock("SR5",.T.,.T.)
	 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
		SR5->R5_CAMPO    	:= aSr5[nx,02]
		SR5->R5_ORDEM    	:= aSr5[nx,03]
		SR5->R5_POSICAO  	:= aSr5[nx,04]
		SR5->R5_TIPO     	:= aSr5[nx,05]
		SR5->R5_TAMANHO  	:= aSr5[nx,06]
		SR5->R5_DECIMAL  	:= aSr5[nx,07]
		SR5->R5_REG		  	:= aSr5[nx,08]
		SR5->R5_DEONDE	  	:= aSr5[nx,09]
		SR5->R5_DE        	:= aSr5[nx,10]
		SR5->R5_QUANTOS	  	:= aSr5[nx,11]
		SR5->R5_TITULO	  	:= aSr5[nx,12]
		SR5->R5_DESCRIC		:= aSr5[nx,13]
		SR5->R5_PICTURE		:= aSr5[nx,14]
		SR5->R5_VALID		:= aSr5[nx,15]
		SR5->R5_USADO		:= aSr5[nx,16]
		SR5->R5_RELACAO		:= aSr5[nx,17]
		SR5->R5_F3			:= aSr5[nx,18]
		SR5->R5_NIVEL		:= aSr5[nx,19]
		SR5->R5_RESERV  	:= aSr5[nx,20]
		SR5->R5_CHECK		:= aSr5[nx,21]
		SR5->R5_CHAVE		:= aSr5[nx,22]
	 	MsUnlock()
	Next nX
	
	If SR5->(dbSeek(RHTamFilial(xFilial("SR5"))+"X15"))
		RecLock("SR5",.F.,.F.)
		SR5->R5_TAMANHO  	:= 3
	 	MsUnlock()
	EndIF
	
	dbSelectArea("SRX")
	SRX->(dbSetOrder(2))
	If SRX->(dbSeek("15"))	
		While SRX->(!Eof()) .And. SRX->RX_TIP == "15"
			If Ascan( aChave,{|X|X[1]==SUBSTR(SRX->RX_COD,1,20)+SUBSTR(SRX->RX_TXT,1,23)}) == 0
				AADD(aChave,{SUBSTR(SRX->RX_COD,1,20)+SUBSTR(SRX->RX_TXT,1,23),SUBSTR(SRX->RX_TXT,55,1)})
		    EndIF
			SRX->(dbSkip())
		Enddo
	    For nX := 1 to len( aChave )
			RecLock("SRX",.T.,.F.)              
			SRX->RX_FILIAL	:= xFilial("SRX")
			SRX->RX_TIP		:= "15"
			SRX->RX_COD 	:= substr( aChave[nx,1],1,20) + "3"
			SRX->RX_TXT 	:= substr( aChave[nx,1],11,23)+ Space(31)+aChave[nx,2]
		 	MsUnlock()
	    Next                                  
	EndIf
Endif
If SR5->( !dbSeek(RHTamFilial(xFilial("SR5")) + "X59" + "0108") )
	aSR5 := {}
	//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo          /descricao       /pict        / valid      /usado/rela/f3/niv /reserv /chek /chave
	Aadd(aSR5,{"X59","X59_DTREAJ","08" ,"05","D",08,0  ,"01","RX_TXT"     ,46,08,"Dt.reajuste" ,"Data do Reajuste"    ,""         ,"NAOVAZIO()" ,"X"  ,""  ,"","0", ""  ,"" ,""})
	For nx:=1 to Len(aSr5)
		RecLock("SR5",.T.,.T.)
	 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
		SR5->R5_CAMPO    	:= aSr5[nx,02]
		SR5->R5_ORDEM    	:= aSr5[nx,03]
		SR5->R5_POSICAO  	:= aSr5[nx,04]
		SR5->R5_TIPO     	:= aSr5[nx,05]
		SR5->R5_TAMANHO  	:= aSr5[nx,06]
		SR5->R5_DECIMAL  	:= aSr5[nx,07]
		SR5->R5_REG		  	:= aSr5[nx,08]
		SR5->R5_DEONDE	  	:= aSr5[nx,09]
		SR5->R5_DE        	:= aSr5[nx,10]
		SR5->R5_QUANTOS	  	:= aSr5[nx,11]
		SR5->R5_TITULO	  	:= aSr5[nx,12]
		SR5->R5_DESCRIC		:= aSr5[nx,13]
		SR5->R5_PICTURE		:= aSr5[nx,14]
		SR5->R5_VALID		:= aSr5[nx,15]
		SR5->R5_USADO		:= aSr5[nx,16]
		SR5->R5_RELACAO		:= aSr5[nx,17]
		SR5->R5_F3			:= aSr5[nx,18]
		SR5->R5_NIVEL		:= aSr5[nx,19]
		SR5->R5_RESERV  	:= aSr5[nx,20]
		SR5->R5_CHECK		:= aSr5[nx,21]
		SR5->R5_CHAVE		:= aSr5[nx,22]
	 	MsUnlock()
	Next nX
EndIf
If SR5->( !dbSeek(RHTamFilial(xFilial("SR5")) + "X14" + "0336") )
	aSR5 := {}
	//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo          /descricao       /pict        / valid/usado/rela/f3/niv /reserv /chek /chave
	Aadd(aSR5,{"X14","X14_SESCOOP","36" ,"27","N",05,02  ,"03","RX_TXT"     ,36,05,"% SESCOOP" ,    "% SESCOOP"    ,"@E 99.99"      ,"" 	,"X", "", "", "0", ""      ,""  ,""})
	For nx:=1 to Len(aSr5)
		RecLock("SR5",.T.,.T.)
	 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
		SR5->R5_CAMPO    	:= aSr5[nx,02]
		SR5->R5_ORDEM    	:= aSr5[nx,03]
		SR5->R5_POSICAO  	:= aSr5[nx,04]
		SR5->R5_TIPO     	:= aSr5[nx,05]
		SR5->R5_TAMANHO  	:= aSr5[nx,06]
		SR5->R5_DECIMAL  	:= aSr5[nx,07]
		SR5->R5_REG		  	:= aSr5[nx,08]
		SR5->R5_DEONDE	  	:= aSr5[nx,09]
		SR5->R5_DE        	:= aSr5[nx,10]
		SR5->R5_QUANTOS	  	:= aSr5[nx,11]
		SR5->R5_TITULO	  	:= aSr5[nx,12]
		SR5->R5_DESCRIC		:= aSr5[nx,13]
		SR5->R5_PICTURE		:= aSr5[nx,14]
		SR5->R5_VALID		:= aSr5[nx,15]
		SR5->R5_USADO		:= aSr5[nx,16]
		SR5->R5_RELACAO		:= aSr5[nx,17]
		SR5->R5_F3			:= aSr5[nx,18]
		SR5->R5_NIVEL		:= aSr5[nx,19]
		SR5->R5_RESERV  	:= aSr5[nx,20]
		SR5->R5_CHECK		:= aSr5[nx,21]
		SR5->R5_CHAVE		:= aSr5[nx,22]
	 	MsUnlock()
	Next nX
EndIf
If SR5->( dbSeek(RHTamFilial(xFilial("SR5")) + "X15" + "0109") )
	If alltrim(SR5->R5_VALID) <> 'fVerifData() .And. ExistCpo("SRV")'
		RecLock("SR5",.F.)
		SR5->R5_VALID		:= 'fVerifData() .And. ExistCpo("SRV")'
		MsUnlock()
	Endif
Endif

If SR5->( dbSeek(RHTamFilial(xFilial("SR5")) + "X15" + "0217") )
	If alltrim(SR5->R5_VALID) <> 'fVerifData() .And. ExistCpo("SRV")'
		RecLock("SR5",.F.)
		SR5->R5_VALID		:= 'fVerifData() .And. ExistCpo("SRV")'
		MsUnlock()
	Endif
Endif

If SR5->( dbSeek(RHTamFilial(xFilial("SR5")) + "X15" + "0327") )
	If alltrim(SR5->R5_VALID) <> 'fVerifData() .And. ExistCpo("SRV")'
		RecLock("SR5",.F.)
		SR5->R5_VALID		:= 'fVerifData() .And. ExistCpo("SRV")'
		MsUnlock()
	Endif
Endif

If	cPaisLoc=="BRA" .and. SR5->( !dbSeek(RhTamFilial(cFilial)+"X32"+"0125") )
	aSR5 := {}
	//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde      /de/qtos/titulo         /descricao         		      /pict    / valid 					/usado /rela /f3     /niv/reserv/chek/chave                    
	Aadd(aSR5,{"X32","X32_CODHOM","25" ,"23","C",03,0  ,"01","RX_TXT"     ,57,3,"Cod Homolog." ,"Codigo do Homolognet     "    ,"@!"    ,"NaoVazio() .and. ValidRCC('S019',M->X32_CODHOM,1,3)",						 "X"  ,""  ,"S19"		,"0", ""    ,""  ,""})
	For nx:=1 to Len(aSr5)
		RecLock("SR5",.T.,.T.)
	 	SR5->R5_ARQUIVO	:= aSr5[nx,01]
		SR5->R5_CAMPO    	:= aSr5[nx,02]
		SR5->R5_ORDEM    	:= aSr5[nx,03]
		SR5->R5_POSICAO  	:= aSr5[nx,04]
		SR5->R5_TIPO     	:= aSr5[nx,05]
		SR5->R5_TAMANHO  	:= aSr5[nx,06]
		SR5->R5_DECIMAL  	:= aSr5[nx,07]
		SR5->R5_REG		  	:= aSr5[nx,08]
		SR5->R5_DEONDE	  	:= aSr5[nx,09]
		SR5->R5_DE        := aSr5[nx,10]
		SR5->R5_QUANTOS	:= aSr5[nx,11]
		SR5->R5_TITULO	  	:= aSr5[nx,12]
		SR5->R5_DESCRIC	:= aSr5[nx,13]
		SR5->R5_PICTURE	:= aSr5[nx,14]
		SR5->R5_VALID		:= aSr5[nx,15]
		SR5->R5_USADO		:= aSr5[nx,16]
		SR5->R5_RELACAO	:= aSr5[nx,17]
		SR5->R5_F3			:= aSr5[nx,18]
		SR5->R5_NIVEL		:= aSr5[nx,19]
		SR5->R5_RESERV  	:= aSr5[nx,20]
		SR5->R5_CHECK		:= aSr5[nx,21]
		SR5->R5_CHAVE		:= aSr5[nx,22]
	 	MsUnlock()
	Next nX 
	
		If SR5->( dbSeek( RhTamFilial() +"X32"+"0126") )
			If ALLTRIM(SR5->R5_VALID) != "Vazio() .OR. ValidRCC('S056',M->X32_MOTDES,1,1)"
				RecLock("SR5",.F.)
 				SR5->R5_VALID		:= "Vazio() .OR. ValidRCC('S056',M->X32_MOTDES,1,1)"
				SR5->( MsUnlock() )
 			EndIf		
		EndIf	
Endif

If cPaisLoc == 'COL'
    // Altera o arquivo X02
    If SR5->(dbSeek(RhTamFilial(cFilial)+"X02"+"0000"))
    	If alltrim(SR5->R5_DESCRIC) <> 'Importacion variables'
    		RecLock("SR5",.F.)
			SR5->R5_DESCRIC		:= 'Importacion variables' 
	 		MsUnlock()
	 	EndIf
    EndIf
    
    // Altera o arquivo X03
	aSR5 := {}
	//         Arquivo   Campo           Ordem  Reg     Titulo          Descricao
	Aadd(aSR5,{"X03"    ,"03"			,"00"  ,"00"   ,''				,'Monedas y billetes'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP"  	,"01"  ,"00"   ,'Tipo'			,'Tipo del registro'			})
	Aadd(aSR5,{"X03"    ,"X03_FILIAL"	,"02"  ,"01"   ,'Sucursal'		,'Sucursal'						})
	Aadd(aSR5,{"X03"    ,"X03_COD01"	,"03"  ,"01"   ,'Fijo'			,'Numero del registro'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP01"	,"04"  ,"01"   ,'Mon./Bil.1'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL01"	,"05"  ,"01"   ,'Valor 1'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP02"	,"06"  ,"01"   ,'Mon./Bil.2'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL02"	,"07"  ,"01"   ,'Valor 2'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP03"	,"08"  ,"01"   ,'Mon./Bil.3'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL03"	,"09"  ,"01"   ,'Valor 3'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP04"	,"10"  ,"01"   ,'Mon./Bil.4'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL04"	,"11"  ,"01"   ,'Valor 4'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_COD02"	,"12"  ,"02"   ,'Fijo'			,'Numero del registro'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP05"	,"13"  ,"02"   ,'Mon./Bil.5'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL05"	,"14"  ,"02"   ,'Valor 5'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP06"	,"15"  ,"02"   ,'Mon./Bil.6'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL06"	,"16"  ,"02"   ,'Valor 6'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP07"	,"17"  ,"02"   ,'Mon./Bil.7'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL07"	,"18"  ,"02"   ,'Valor 7'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP08"	,"19"  ,"02"   ,'Mon./Bil.8'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL08"	,"20"  ,"02"   ,'Valor 8'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_COD03"	,"21"  ,"03"   ,'Fijo'			,'Numero del registro'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP09"	,"22"  ,"03"   ,'Mon./Bil.9'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL09"	,"23"  ,"03"   ,'Valor 9'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP10"	,"24"  ,"03"   ,'Mon./Bil.10'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL10"	,"25"  ,"03"   ,'Valor 10'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP11"	,"26"  ,"03"   ,'Mon./Bil.11'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL11"	,"27"  ,"03"   ,'Valor 11'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP12"	,"28"  ,"03"   ,'Mon./Bil.12'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL12"	,"29"  ,"03"   ,'Valor 12'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_COD04"	,"30"  ,"04"   ,'Fijo'			,'Numero del registro'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP13"	,"31"  ,"04"   ,'Mon./Bil.13'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL13"	,"32"  ,"04"   ,'Valor 13'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP14"	,"33"  ,"04"   ,'Mon./Bil.14'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL14"	,"34"  ,"04"   ,'Valor 14'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP15"	,"35"  ,"04"   ,'Mon./Bil.15'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL15"	,"36"  ,"04"   ,'Valor 15'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP16"	,"37"  ,"04"   ,'Mon./Bil.16'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL16"	,"38"  ,"04"   ,'Valor 16'		,'Val. moneda/billete' 			})
	
	If SR5->(dbSeek(RhTamFilial(cFilial)+"X03"))
		While SR5->(!Eof()) .And. SR5->R5_ARQUIVO == "X03"
			//Valida se o R5_CAMPO da vez se encontra no array aSR5
			If Ascan(aSR5,{|X| X[2] == Alltrim(SR5->R5_CAMPO)}) > 0
				//Encontrando o R5_CAMPO no aSR5, pega a sua posicao no array
				nPos := Ascan(aSR5,{|X| X[2] == Alltrim(SR5->R5_CAMPO)})			
				If AllTrim(SR5->R5_TITULO) <> aSr5[nPos,5] .OR. AllTrim(SR5->R5_DESCRIC)	<> aSr5[nPos,6]			 
					//Altera o titulo e descricao conforme o conteudo do Array
					RecLock("SR5",.F.)
			   		SR5->R5_TITULO	  	:= aSr5[nPos,5]
					SR5->R5_DESCRIC		:= aSr5[nPos,6]
			   		MsUnlock()
			  	EndIf
			EndIf
			SR5->(dbSkip())
		Enddo
	EndIf	
		
    // Altera o arquivo X06
	aSR5 := {}
	//         Arquivo   Campo           Ordem  Reg     Titulo          Descricao
	Aadd(aSR5,{"X06"    ,"06"			,"00"  ,"00"   ,''				,'Mensajes'				})
	Aadd(aSR5,{"X06"    ,"X06_TIP"		,"01"  ,"00"   ,'Tipo'			,'Tipo del registro'	})
	Aadd(aSR5,{"X06"    ,"X06_FILIAL"	,"02"  ,"01"   ,'Sucursal'		,'Sucursal'				})
	Aadd(aSR5,{"X06"    ,"X06_EMPRE1"	,"03"  ,"01"   ,'Sucursal'		,'Sucursal'				})
	Aadd(aSR5,{"X06"    ,"X06_COD2"		,"04"  ,"01"   ,'Codigo'		,'Codigo del mensaje'	})
	Aadd(aSR5,{"X06"    ,"X06_DESCRI"	,"05"  ,"01"   ,'Mensaje'		,'Mensaje'				})
	
	
	If SR5->(dbSeek(RhTamFilial(cFilial)+"X06"))
		While SR5->(!Eof()) .And. SR5->R5_ARQUIVO == "X06"
			//Valida se o R5_CAMPO da vez se encontra no array aSR5
			If Ascan(aSR5,{|X| X[2] == Alltrim(SR5->R5_CAMPO)}) > 0
				//Encontrando o R5_CAMPO no aSR5, pega a sua posicao no array
				nPos := Ascan(aSR5,{|X| X[2] == Alltrim(SR5->R5_CAMPO)})			
				If AllTrim(SR5->R5_TITULO) <> aSr5[nPos,5] .OR. AllTrim(SR5->R5_DESCRIC)	<> aSr5[nPos,6]			 
					//Altera o titulo e descricao conforme o conteudo do Array			
					RecLock("SR5",.F.)
					SR5->R5_TITULO	  	:= aSr5[nPos,5]
					SR5->R5_DESCRIC		:= aSr5[nPos,6]
				 	MsUnlock()
			 	EndIf
			EndIf
			SR5->(dbSkip())
		Enddo
	EndIf
	
	// Altera o arquivo X59
	aSR5 := {}
	//         Arquivo   Campo           Ordem  Reg     Titulo          Descricao
	Aadd(aSR5,{"X59"    ,"59"			,"00"  ,"00"   ,''				,'Tareas'				})
	Aadd(aSR5,{"X59"    ,"X59_TIP"		,"01"  ,"00"   ,'Tipo'			,'Tipo del registro'	})
	Aadd(aSR5,{"X59"    ,"X59_FILIAL"	,"02"  ,"01"   ,'Sucursal'		,'Sucursal'				})
	Aadd(aSR5,{"X59"    ,"X59_COD1"		,"03"  ,"01"   ,'Fijo'			,'Parte fija'			})
	Aadd(aSR5,{"X59"    ,"X59_COD2"		,"04"  ,"01"   ,'Cod. Tarea'	,'Codigo de la tarea'	})
	Aadd(aSR5,{"X59"    ,"X59_DESCRI"	,"05"  ,"01"   ,'Descripcion'	,'Descripcion'			})
	Aadd(aSR5,{"X59"    ,"X59_VALUNI"	,"06"  ,"01"   ,'Val.Unitario'	,'Valor unitario'		})
	Aadd(aSR5,{"X59"    ,"X59_CODVER"	,"07"  ,"01"   ,'Cod.Concepto'	,'Codigo del concepto'	})
	Aadd(aSR5,{"X59"    ,"X59_DTREAJ"	,"08"  ,"01"   ,'Fc. Reajuste'	,'Fecha del reajuste'	})
	
	
	If SR5->(dbSeek(RhTamFilial(cFilial)+"X59"))
		While SR5->(!Eof()) .And. SR5->R5_ARQUIVO == "X59"
			//Valida se o R5_CAMPO da vez se encontra no array aSR5
			If Ascan(aSR5,{|X| X[2] == Alltrim(SR5->R5_CAMPO)}) > 0
				//Encontrando o R5_CAMPO no aSR5, pega a sua posicao no array
				nPos := Ascan(aSR5,{|X| X[2] == Alltrim(SR5->R5_CAMPO)})			
				If AllTrim(SR5->R5_TITULO) <> aSr5[nPos,5] .OR. AllTrim(SR5->R5_DESCRIC)	<> aSr5[nPos,6]			 
					//Altera o titulo e descricao conforme o conteudo do Array			
					RecLock("SR5",.F.)
					SR5->R5_TITULO	  	:= aSr5[nPos,5]
					SR5->R5_DESCRIC		:= aSr5[nPos,6]
				 	MsUnlock()
				EndIf
			EndIf
			SR5->(dbSkip())
		Enddo
	EndIf
	
EndIf

If cPaisLoc == 'ARG'
    
    // Altera o arquivo X03
	aSR5 := {}
	//         Arquivo   Campo           Ordem  Reg     Titulo          Descricao
	Aadd(aSR5,{"X03"    ,"03"			,"00"  ,"00"   ,''				,'Monedas y billetes'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP"  	,"01"  ,"00"   ,'Tipo'			,'Tipo del registro'			})
	Aadd(aSR5,{"X03"    ,"X03_FILIAL"	,"02"  ,"01"   ,'Sucursal'		,'Sucursal'						})
	Aadd(aSR5,{"X03"    ,"X03_COD01"	,"03"  ,"01"   ,'Fijo'			,'Numero del registro'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP01"	,"04"  ,"01"   ,'Mon./Bil.1'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL01"	,"05"  ,"01"   ,'Valor 1'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP02"	,"06"  ,"01"   ,'Mon./Bil.2'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL02"	,"07"  ,"01"   ,'Valor 2'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP03"	,"08"  ,"01"   ,'Mon./Bil.3'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL03"	,"09"  ,"01"   ,'Valor 3'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP04"	,"10"  ,"01"   ,'Mon./Bil.4'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL04"	,"11"  ,"01"   ,'Valor 4'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_COD02"	,"12"  ,"02"   ,'Fijo'			,'Numero del registro'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP05"	,"13"  ,"02"   ,'Mon./Bil.5'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL05"	,"14"  ,"02"   ,'Valor 5'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP06"	,"15"  ,"02"   ,'Mon./Bil.6'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL06"	,"16"  ,"02"   ,'Valor 6'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP07"	,"17"  ,"02"   ,'Mon./Bil.7'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL07"	,"18"  ,"02"   ,'Valor 7'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP08"	,"19"  ,"02"   ,'Mon./Bil.8'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL08"	,"20"  ,"02"   ,'Valor 8'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_COD03"	,"21"  ,"03"   ,'Fijo'			,'Numero del registro'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP09"	,"22"  ,"03"   ,'Mon./Bil.9'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL09"	,"23"  ,"03"   ,'Valor 9'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP10"	,"24"  ,"03"   ,'Mon./Bil.10'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL10"	,"25"  ,"03"   ,'Valor 10'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP11"	,"26"  ,"03"   ,'Mon./Bil.11'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL11"	,"27"  ,"03"   ,'Valor 11'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP12"	,"28"  ,"03"   ,'Mon./Bil.12'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL12"	,"29"  ,"03"   ,'Valor 12'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_COD04"	,"30"  ,"04"   ,'Fijo'			,'Numero del registro'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP13"	,"31"  ,"04"   ,'Mon./Bil.13'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL13"	,"32"  ,"04"   ,'Valor 13'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP14"	,"33"  ,"04"   ,'Mon./Bil.14'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL14"	,"34"  ,"04"   ,'Valor 14'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP15"	,"35"  ,"04"   ,'Mon./Bil.15'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL15"	,"36"  ,"04"   ,'Valor 15'		,'Val. moneda/billete'			})
	Aadd(aSR5,{"X03"    ,"X03_TIP16"	,"37"  ,"04"   ,'Mon./Bil.16'	,'Tipo moneda o billete'		})
	Aadd(aSR5,{"X03"    ,"X03_VAL16"	,"38"  ,"04"   ,'Valor 16'		,'Val. moneda/billete' 			})
	
	If SR5->(dbSeek(RhTamFilial(cFilial)+"X03"))
		While SR5->(!Eof()) .And. SR5->R5_ARQUIVO == "X03"
			//Valida se o R5_CAMPO da vez se encontra no array aSR5
			If Ascan(aSR5,{|X| X[2] == Alltrim(SR5->R5_CAMPO)}) > 0
				//Encontrando o R5_CAMPO no aSR5, pega a sua posicao no array
				nPos := Ascan(aSR5,{|X| X[2] == Alltrim(SR5->R5_CAMPO)})			
				If AllTrim(SR5->R5_TITULO) <> aSr5[nPos,5] .OR. AllTrim(SR5->R5_DESCRIC)	<> aSr5[nPos,6]			 
					//Altera o titulo e descricao conforme o conteudo do Array
					RecLock("SR5",.F.)
			   		SR5->R5_TITULO	  	:= aSr5[nPos,5]
					SR5->R5_DESCRIC		:= aSr5[nPos,6]
			   		MsUnlock()
			  	EndIf
			EndIf
			SR5->(dbSkip())
		Enddo
	EndIf

EndIf

RestArea(aArea)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fReOrdSR5 ºAutor  ³Mauricio MR         º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Reordena o Grupo de Registros do Parametro em funcao       º±±
±±º          ³ das modificacoes realizadas.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fReOrdSR5(aAliasReg)
Local cDeondeReg	:= ""   
Local cReg			:= ""
Local nProxDe		:= 0
Local nLenaAliasReg	:= len(aAliasReg) 
Local nPosicao		:= 0
Local nPosOrdem		:= SR5->(FieldPos("R5_ORDEM")) 
Local nPosPosicao	:= SR5->(FieldPos("R5_POSICAO")) 
Local nPosDeOnde	:= SR5->(FieldPos("R5_DEONDE"))
Local nPosDe		:= SR5->(FieldPos("R5_DE"))
Local nPosTipo		:= SR5->(FieldPos("R5_TIPO"))
Local nPosReg		:= SR5->(FieldPos("R5_REG"))  
Local nPosRelacao	:= SR5->(FieldPos("R5_RELACAO"))  
Local nPosQuantos	:= SR5->(FieldPos("R5_QUANTOS"))

Local nX

For nX:=2 To nLenaAliasReg
		    
    //-- Altera a Ordem de exibicao do campo (Estrutura do Arquivo)  
	aAliasReg[nX, 1, nPosOrdem  ] :=  STRZERO(nX -1, 2 )
	
	//-- Altera a Ordem de exibicao do campo (Instancia da Estrutura)	
	IF !EMPTY(aAliasReg[nX, 1, nPosPosicao ] )
    	aAliasReg[nX, 1, nPosPosicao ] :=  STRZERO(++nPosicao, 2 )
    Endif
        
    //-- Verifica quebra de Tipo no mesmo registro (obtem apenas as 6 primeiras posicoes pois
    //-- a sequencia para os campos _CodChave e _Cod permanece).  
    //-- Reordena o inicio e fim das informacoes
    If !Empty( aAliasReg[nX, 1, nPosDeOnde ] )
       If ( Substr( aAliasReg[nX, 1, nPosDeOnde ], 1, 6 ) + aAliasReg[nX, 1, nPosReg ] ) <> cDeondeReg   
          nProxDe	:= 1
          cDeondeReg:= Substr( aAliasReg[nX, 1, nPosDeOnde ], 1 , 6) + aAliasReg[nX, 1, nPosReg ]                
          //-- Incrementa o Reg a cada quebra de RX_COD
          cReg		:= If(UPPER(ALLTRIM(Substr(cDeOndeReg,1,6))) == "RX_COD",  StrZero( Val( cReg ) + 1, 2 ), cReg)
       Endif   
	   aAliasReg[nX, 1, nPosDe ] 	:= nProxDe  
	   nProxDE						:= nProxDe +  aAliasReg[nX, 1, nPosQuantos ] 
	   
       //-- Recria R5_RELACAO
	   If aAliasReg[nX, 1, nPosTipo ] == "F"
     	  aAliasReg[nX, 1, nPosRelacao]	:= Alltrim(Str(VAl(cReg))) 
	   Endif
   
	Else
		cDeondeReg:= Substr( aAliasReg[nX, 1, nPosDeOnde ], 1 , 6) + aAliasReg[nX, 1, nPosReg ]  
		cReg	  := "00"
	Endif
	  
    //-- Recria R5_REG
    aAliasReg[nX, 1, nPosReg ] := cReg  
 	        
Next nX	   

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAltArqSR5ºAutor  ³Mauricio MR         º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava as alteracoes na estrutura do SR5 para o grupo de    º±±
±±º          ³ registros informado.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function fAltArqSR5( aAliasReg) 
Local lNovo
Local nLenAliasReg	:= len(aAliasReg)
Local nX
Local nY     

Begin Transaction
    //-- Grava de Tras para frente para evitar erro de integridade.
	For nX:=nLenAliasReg to 1 Step -1
        //-- Verifica se trata-se de um registro novo ou antigo
        If !( lNovo := Empty( aAliasReg[nX, 2] ) )
	        //-- Posiciona
	        SR5->( DbGoto(aAliasReg[nX, 2] ) )
		Endif
        //-- Bloqueia para Incluir ou Alterar
        SR5->( RecLock("SR5", lNovo) )          
        //-- Grava cada uma das colunas do registro lido anteriormente
        For nY:= 1 to Len( aAliasReg[nX, 1 ] )
        	SR5->( FieldPut( nY ,  aAliasReg[nX, 1, nY ] ) )
	    Next nY
		SR5->( MsUnlock() )          	    
	Next nX	
	   
End Transaction

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³|Convert45ºAutor  ³Mauricio MR         º Data ³  12/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte o parametro 45 gravado sem o Cpo Ano como chave	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Convert45()

Local aSrx			:= {}
Local cAliasSRX 	:= "SRX" 
Local cConteudo
Local cNewConteudo
Local lQueryOpened  := .F. 
Local lRet			:= .T.
Local nX
/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Verifica se a Execucao eh no AS/400                          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
#IFDEF TOP
	Local cQuery 	:= ""
	Local lExInAs400 
    Local aStru 
#ENDIF

#IFDEF TOP
    //-- Para Top com excecao de AS/400 abre como Query 
   	lExInAs400 := ExeInAs400()              
    If !lExInAs400
	    aStru := (cAliasSRX)->( dbStruct() )
	
		dbSelectArea(cAliasSRX)
		dbCloseArea()               
		cQuery := "SELECT "
		cQuery +=	"RX_FILIAL, "
		cQuery +=	"RX_TIP, "
		cQuery +=	"RX_COD, "
		cQuery +=	"R_E_C_N_O_ RECNO "
		cQuery += "FROM "
		cQuery += 	RetSqlName("SRX") + " "
		cQuery += "WHERE "
		cQuery +=	"RX_TIP = '45' "
		cQuery += "ORDER BY "
		cQuery +=	"RX_FILIAL, RX_TIP, RX_COD"
		cQuery := ChangeQuery(cQuery)
	  	( lQueryOpened := MsOpenDbf(.T.,"TOPCONN",TcGenQry(Nil,Nil,cQuery),cAliasSRX,.T.,.T.) )
    Else
		//-- Para AS/400 abre como Codebase
		lQueryOpened  := .F.
    Endif                   
    
#ELSE
	lQueryOpened	:= .F. 
#ENDIF       

//-- se nao abriu a query ou se nao for Top abre como CodeBase
If !lQueryOpened 
	dbSelectArea(cAliasSRX)
	dbSetOrder(1)
	dbSeek(xfilial(cAliasSRX)+"45")
Endif

dbSelectArea(cAliasSRX)
While (cAliasSRX)->( !Eof() .and. RX_TIP = "45" )
    cConteudo		:= (cAliasSRX)->RX_COD
    If ! ( Substr(cConteudo,13,4) == "2004" )
    	cNewConteudo	:= SUBSTR(cConteudo,1,FWGETTAMFILIAL)+'2004'+ SUBSTR(cConteudo,FWGETTAMFILIAL+1,2)

	    #IFDEF TOP
			If lQueryOpened  
		    	Aadd(aSrx,{cNewConteudo, (cAliasSRX)->( RECNO ) }) 
		    Else
				Aadd(aSrx,{ cNewConteudo, (cAliasSRX)->(RECNO()) })    	
		    Endif
		#ELSE
			Aadd(aSrx,{ cNewConteudo,  (cAliasSRX)->(RECNO()) })
		#ENDIF		                               
    Endif
	(cAliasSRX)->(dbSkip())
Enddo

If ( lQueryOpened )
	dbSelectARea(cAliasSRX)
	dbCloseArea()
	dbSelectArea("SRX")
EndIf

For nX := 1 to Len(aSrx)
	(cAliasSRX)->( dbGoto(aSrx[nX,2]) )
	(cAliasSRX)->(Reclock("SRX",.F.))
	(cAliasSRX)->RX_COD:= aSrx[nX,1] 
	(cAliasSRX)->(MsUnlock())
Next nX	

dbSelectArea("SRX")  
dbSetOrder(1)
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAtualHelpºAutor  ³Mauricio MR         º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria novo Help de Campo para os novos campos do parametro  º±±
±±º          ³ 45.					                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fAtualHelp(cFil)
Local aHelpPor	
Local aHelpEng
Local aHelpSpa	

Local lUpDate 


/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Help do campo Ano-base (X45_AA1) do parametro 45 (RAIS)      ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	aHelpPor	:={}
	aHelpEng	:={}
	aHelpSpa	:={} 
	
	//- Atualiza Help do campo 'X45_AA1'	
	AADD(aHelpPor, 'Informe o ano-base da declaração da '    	)
	AADD(aHelpPor, 'RAIS. '		                            	)
	AADD(aHelpPor, 'Digite um ano com 4 algarismos'				)
	AADD(aHelpPor, 'válidos. Por exemplo: 2005.'					)
	
	AADD(aHelpEng, 'Informe o ano-base da declaração da '    	)
	AADD(aHelpEng, 'RAIS. '		                           		)
	AADD(aHelpEng, 'Digite um ano com 4 algarismos'				)
	AADD(aHelpEng, 'válidos. Por exemplo: 2005.'				)
	
	AADD(aHelpSpa, 'Informe o ano-base da declaração da '    	)
	AADD(aHelpSpa, 'RAIS.'		                            	)
	AADD(aHelpSpa, 'Digite um ano com 4 algarismos'				)
	AADD(aHelpSpa, 'válidos. Por exemplo: 2005.'				)
		
	lUpDate := .F.
	PutSX1Help("P"+'X45_AA1',aHelpPor,aHelpEng,aHelpSpa,lUpDate)	 
/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Help do campo Ano-base (X45_AA1) do parametro 45 (RAIS)      ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	aHelpPor	:={}
	aHelpEng	:={}
	aHelpSpa	:={} 
	
	//- Atualiza Help do campo "X45_EXERAT"	
	AADD(aHelpPor, 'Informe se o estabelecimento exerceu ' 	)
	AADD(aHelpPor, 'atividade durante o ano-base da '		)        
	AADD(aHelpPor, 'declaração da RAIS.' 	   				)
	AADD(aHelpPor, 'Digite:'  								)
	AADD(aHelpPor, '1, para "Sim" - Exerceu atividade.' 	)
	AADD(aHelpPor, '2, para "Não" - Não exerceu atividade.' )

	AADD(aHelpEng, 'Informe se o estabelecimento exerceu ' 	)
	AADD(aHelpEng, 'atividade durante o ano-base da '		)        
	AADD(aHelpEng, 'declaração da RAIS.' 	   				)
	AADD(aHelpEng, 'Digite:'  								)
	AADD(aHelpEng, '1, para "Sim" - Exerceu atividade.' 	)
	AADD(aHelpEng, '2, para "Não" - Não exerceu atividade.' )
	
	AADD(aHelpSpa, 'Informe se o estabelecimento exerceu ' 	)
	AADD(aHelpSpa, 'atividade durante o ano-base da '		)        
	AADD(aHelpSpa, 'declaração da RAIS.' 	   				)
	AADD(aHelpSpa, 'Digite:'  								)
	AADD(aHelpSpa, '1, para "Sim" - Exerceu atividade.' 	)
	AADD(aHelpSpa, '2, para "Não" - Não exerceu atividade.'	)	
	
	lUpDate := .F.
	PutSX1Help("P"+"X45_EXERAT",aHelpPor,aHelpEng,aHelpSpa,lUpDate)	 
	
Return


/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³03/01/2007³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA150                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   
Static Function MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
 Local aRotina :=     { { STR0004 , "gp150Pes", 0 , 1},;   //"Pesquisa"
	   					{ STR0005 , "gp150Mnt", 0 , 2},;    //"Visualizar"
			     		{ STR0006 , "gp150Mnt", 0 , 3},;   //"Incluir"
						{ STR0007 , "gp150Mnt", 0 , 4},;   //"Alterar"
						{ STR0008 , "gp150Imp", 0 , 6},;   //"Listar"
						{ STR0009 , "gp150Mnt", 0 , 5} }   //"Excluir"

Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AcertHLP ºAutor  ³ Ademar Fernandes   º Data ³  20/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclui ou atualiza o Helps dos campos no SX3               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA080                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcertHLP()
Local aArea 	:= GetArea()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local lUpdate	:= .T.

//// A T U A L I Z A C O E S  P A R A  M E X I C O     
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
If cPaisLoc == "MEX"
	
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X61_INDENI"
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Limpa o Array para ser utilizado pelo campo
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	//Atualiza Help do campo 
	//#            123456789+123456789+123456789+123456789+
	AADD(aHelpPor,'Informe "S" para que o sistema calcule a')
	AADD(aHelpPor,'Indenização por tempo de serviço, corres')
	AADD(aHelpPor,'pondente a um salário por ano de serviço')
	AADD(aHelpPor,'Esta indenização é aplicavel aos funcio-')
	AADD(aHelpPor,'nários não optantes do FGTS.            ')
	AADD(aHelpPor,'Ou informe "N" para que este cálculo não')
	AADD(aHelpPor,'seja feito.                             ')
	
	AADD(aHelpSpa,'Informe "S" para que el sistema calcule ')
	AADD(aHelpSpa,'la indemnización por antigüedad, corres-')
	AADD(aHelpSpa,'pondiente a  un sueldo por año de servi-')
	AADD(aHelpSpa,'cio. Esta indemnización se aplica a los ')
	AADD(aHelpSpa,'empleados que no optaron por el FGTS.   ')
	AADD(aHelpSpa,'O informe "N" para que este cálculo no  ')
	AADD(aHelpSpa,'sea efectuado.                          ')
	
	AADD(aHelpEng,'Enter "S" so that the system can assess ')
	AADD(aHelpEng,'indemnification for length of service,  ')
	AADD(aHelpEng,'corresponding to  a salary per year wor-')
	AADD(aHelpEng,'ked. This indemnification applies to em-')
	AADD(aHelpEng,'ployees that did not choose FGTS.       ')
	AADD(aHelpEng,'Or enter "N" not to make this calculation')
	//Adiciona a Descricao do Problema
	PutSX1Help("P"+"X61_INDENI",aHelpPor,aHelpEng,aHelpSpa,lUpDate)
	
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X61_13RESC"
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Limpa o Array para ser utilizado pelo campo
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	//Atualiza Help do campo 
	//#            123456789+123456789+123456789+123456789+
	AADD(aHelpPor,'Informe "S" para que o sistema calcule o')
	AADD(aHelpPor,'13º Salário pago em rescisão.           ')
	AADD(aHelpPor,'Ou informe "N" para que este cálculo não')
	AADD(aHelpPor,'seja feito.                             ')
	
	AADD(aHelpSpa,'Informe "S" para que el sistema calcule ')
	AADD(aHelpSpa,'el Aguinaldo pago en la Liq.Final.      ')
	AADD(aHelpSpa,'O informe "N" para que este cálculo no  ')
	AADD(aHelpSpa,'sea efectuado.                          ')
	
	AADD(aHelpEng,'Enter "S" so that system can assess 13th')
	AADD(aHelpEng,'salary in rescission.                   ')
	AADD(aHelpEng,'Or enter "N" not to make this calculation')
	//Adiciona a Descricao do Problema
	PutSX1Help("P"+"X61_13RESC",aHelpPor,aHelpEng,aHelpSpa,lUpDate)
	
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X61_FERPRO"
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Limpa o Array para ser utilizado pelo campo
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	//Atualiza Help do campo 
	//#            123456789+123456789+123456789+123456789+
	AADD(aHelpPor,'Informe "S" para que o sistema calcule a')
	AADD(aHelpPor,'Férias Proporcionais na rescisão.       ')
	AADD(aHelpPor,'Ou informe "N" para que este cálculo não')
	AADD(aHelpPor,'seja feito.                             ')
	
	AADD(aHelpSpa,'Informe "S" para que el sistema calcule ')
	AADD(aHelpSpa,'las vacaciones proporcionales en la Liq.')
	AADD(aHelpSpa,'Final.                                  ')
	AADD(aHelpSpa,'O informe "N" para que este cálculo no  ')
	AADD(aHelpSpa,'sea efectuado.                          ')
	
	AADD(aHelpEng,'Enter "S" so that system can assess the ')
	AADD(aHelpEng,'proportional holidays during rescission.')
	AADD(aHelpEng,'Or enter "N" not to make this calculation')
	//Adiciona a Descricao do Problema
	PutSX1Help("P"+"X61_FERPRO",aHelpPor,aHelpEng,aHelpSpa,lUpDate)
	
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X61_SDOSAL"
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Limpa o Array para ser utilizado pelo campo
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	//Atualiza Help do campo 
	//#            123456789+123456789+123456789+123456789+
	AADD(aHelpPor,'Informe "S" para que o sistema calcule o')
	AADD(aHelpPor,'Saldo de Salário na rescisão.           ')
	AADD(aHelpPor,'Ou informe "N" para que este cálculo não')
	AADD(aHelpPor,'seja feito.                             ')
	
	AADD(aHelpSpa,'Informe "S" para que el sistema calcule ')
	AADD(aHelpSpa,'el Saldo de Sueldo en la Liq.Final.     ')
	AADD(aHelpSpa,'O informe "N" para que este cálculo no  ')
	AADD(aHelpSpa,'sea efectuado.                          ')
	
	AADD(aHelpEng,'Enter "S" so that system can assess the ')
	AADD(aHelpEng,'Salary Balance in rescission.           ')
	AADD(aHelpPor,'Or enter "N" not to make this calculation')
	//Adiciona a Descricao do Problema
	PutSX1Help("P"+"X61_SDOSAL",aHelpPor,aHelpEng,aHelpSpa,lUpDate)
Endif
//// F I M  D A S  A T U A L I Z A C O E S  P A R A  M E X I C O    
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ

RestArea(aArea)

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaX61 ºAutor  ³Alceu Pereira       º Data ³ 15/07/10    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta a tabela SIGAGPE R5_ARQUIVO = X61(Tipos de Finiquito)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ GPEA150                                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AjustaX61()

Local aArea 	:= GetArea()

dbSelectArea("SR5")
dbSetOrder(1)

//Alteracao na X61 (Tipos de Finiquito)
If SR5->( dbSeek(RHTamFilial(xFilial("SR5")) + "X61" + "01" + "08") )     
	RecLock("SR5",.F.)
	SR5->R5_PICTURE := '@!'
	SR5->( MsUnlock() )  
EndIf	

RestArea(aArea)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fX14Dec  ºAutor  ³Allyson M           º Data ³  14/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Migra os campos para nova estrutura com 4 registros         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fX14Dec()

Local aSrx			:= {}
Local aStru 		:= {}
Local cAliasSRX 	:= "SRX" 
Local cQuery 		:= ""
Local nTamFilial	:= TamSX3("RX_COD")[1]-9
Local cTxtReg1		:= ""
Local cTxtReg2		:= ""
Local cTxtReg3		:= ""
Local cTxtReg4		:= ""
Local lExInAs400    := .F.
Local lQueryOpened  := .F. 
Local nX           	:= 0

//Verifica se esta na estrutura antiga do X14, que possui 3 linhas de registro
If fVerX14Dec()
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Verifica se a Execucao eh no AS/400                          ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	#IFDEF TOP
	    //-- Para Top com excecao de AS/400 abre como Query 
	   	lExInAs400 := ExeInAs400()              
	    If !lExInAs400
		    aStru := (cAliasSRX)->( dbStruct() )
		
			dbSelectArea( cAliasSRX )
			dbCloseArea()               
			cQuery := "SELECT RX_FILIAL, RX_TIP, RX_COD, RX_TXT, "
			cQuery += "R_E_C_N_O_ RECNO FROM "+  RetSqlName( "SRX" )
			cQuery += " WHERE RX_TIP = '14' "
			cQuery += " AND D_E_L_E_T_ = ' ' "
			cQuery += " ORDER BY RX_FILIAL,RX_TIP,RX_COD "
			cQuery := ChangeQuery( cQuery )
		  	lQueryOpened := MsOpenDbf( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAliasSRX, .T., .T. ) 
	    Else
			//-- Para AS/400 abre como Codebase
			lQueryOpened  := .F.
	    Endif                   
	    
	#ELSE
		lQueryOpened	:= .F. 
	#ENDIF       
	
	//-- se nao abriu a query ou se nao for Top abre como CodeBase
	If !lQueryOpened 
		dbSelectArea(cAliasSRX)
		dbSetOrder(1)
		dbSeek(xfilial(cAliasSRX)+"14")
	Endif
	
	While (cAliasSRX)->( !Eof() .and. RX_TIP = "14")
	    #IFDEF TOP
			If lQueryOpened  
		    	Aadd( aSrx,{ (cAliasSRX)->RX_COD, (cAliasSRX)->RX_TXT, (cAliasSRX)->( RECNO ), (cAliasSRX)->RX_FILIAL } ) 
		    Else
				Aadd( aSrx,{ (cAliasSRX)->RX_COD, (cAliasSRX)->RX_TXT, (cAliasSRX)->(RECNO()), (cAliasSRX)->RX_FILIAL } )    	
		    Endif
		#ELSE
			Aadd( aSrx,{ (cAliasSRX)->RX_COD, (cAliasSRX)->RX_TXT, (cAliasSRX)->(RECNO()), (cAliasSRX)->RX_FILIAL } )
		#ENDIF		                               

		(cAliasSRX)->( dbSkip() )
	Enddo
	
	If ( lQueryOpened )
		dbSelectARea( cAliasSRX )
		dbCloseArea()
		dbSelectArea( "SRX" )
	EndIf
	
	If !Empty( aSrx )
		For nX := 1 To Len( aSrx )
			(cAliasSRX)->( dbGoto( aSrx[nX, 3] ) )
		   	If Substr( aSrx[nX,1], nTamFilial + 8, 1 ) == "1"
	        	cTxtReg1 := Substr( aSrx[nX, 2], 1, 24 ) // X14_PEREMP + X14_PERTER + X14_PERACT
	        	cTxtReg1 += Str( Val( Substr( aSrx[nX, 2], 25, 7 ) ), 8, 4 ) 	// X14_FGTS
	        	cTxtReg1 += Substr( aSrx[nX, 2], 32, 16 ) // X14_PRO13 + X14_PROFER

	  			If (cAliasSRX)->( Reclock( "SRX", .F. ) )
					(cAliasSRX)->RX_TXT := cTxtReg1
				   	(cAliasSRX)->( MsUnlock() )
			   	EndIf
			ElseIf Substr( aSrx[nX,1], nTamFilial + 8, 1 ) == "2" 
	        	cTxtReg2 := Str( Val( Substr( aSrx[nX, 2], 1, 5 ) ), 8, 4 ) 	// X14_SALEDU
	        	cTxtReg2 += Str( Val( Substr( aSrx[nX, 2], 6, 5 ) ), 8, 4 ) 	// X14_INCRA 
	        	cTxtReg2 += Str( Val( Substr( aSrx[nX, 2], 11, 5 ) ), 8, 4 ) 	// X14_SENAI 
	        	cTxtReg2 += Str( Val( Substr( aSrx[nX, 2], 16, 5 ) ), 8, 4 ) 	// X14_SESI  
		       	cTxtReg2 += Str( Val( Substr( aSrx[nX, 2], 21, 5 ) ), 8, 4 ) 	// X14_SENAC 
		       	cTxtReg2 += Str( Val( Substr( aSrx[nX, 2], 26, 5 ) ), 8, 4 ) 	// X14_SESC  
	        	cTxtReg2 += Str( Val( Substr( aSrx[nX, 2], 31, 5 ) ), 8, 4 ) 	// X14_SEBRAE

	  			If (cAliasSRX)->( Reclock( "SRX", .F. ) )
					(cAliasSRX)->RX_TXT := cTxtReg2
				   	(cAliasSRX)->( MsUnlock() )
			   	EndIf

	        	cTxtReg3 += Str( Val( Substr( aSrx[nX, 2], 36, 5 ) ), 8, 4 ) 	// X14_DPC   
	        	cTxtReg3 += Str( Val( Substr( aSrx[nX, 2], 41, 5 ) ), 8, 4 ) 	// X14_FAER  
	        	cTxtReg3 += Str( Val( Substr( aSrx[nX, 2], 46, 5 ) ), 8, 4 ) 	// X14_SENAR  
	        	cTxtReg3 += Str( Val( Substr( aSrx[nX, 2], 51, 5 ) ), 8, 4 ) 	// X14_SECONC
	        	cTxtReg3 += Substr( aSrx[nX, 2], 56, 4 ) // X14_TERCEI
			ElseIf Substr( aSrx[nX,1], nTamFilial + 8, 1 ) == "3" 
	  			cTxtReg3 += Substr( aSrx[nX, 2], 1, 21 ) // X14_CODEMP + X14_PROVRE
	  			
	  			If (cAliasSRX)->( Reclock( "SRX", .F. ) )
					(cAliasSRX)->RX_TXT := cTxtReg3
				   	(cAliasSRX)->( MsUnlock() )
			   	EndIf
			   	
	        	cTxtReg4 := Str( Val ( Substr( aSrx[nX, 2], 22, 5 ) ), 8, 4 ) 	// X14_SEST   
	        	cTxtReg4 += Str( Val ( Substr( aSrx[nX, 2], 27, 5 ) ), 8, 4 ) 	// X14_SENAT  
				cTxtReg4 += Substr( aSrx[nX, 2], 32, 5 ) // X14_SIMPLE + X14_CODGPS
	        	cTxtReg4 += Str( Val ( Substr( aSrx[nX, 2], 37, 5 ) ), 8, 4 ) 	// X14_SESCOO 
				cTxtReg4 += Substr( aSrx[nX, 2], 42, 11 ) // X14_RECFAT + X14_MINGPS
	        	cTxtReg4 += Str( Val ( Substr( aSrx[nX, 2], 53, 5 ) ), 8, 4 ) 	// X14_PERRAT

	  			If (cAliasSRX)->( Reclock( "SRX", .T. ) )
					(cAliasSRX)->RX_FILIAL 	:= aSrx[nX, 4]
					(cAliasSRX)->RX_TIP 	:= "14"
					(cAliasSRX)->RX_COD 	:= Substr( aSrx[nX,1], 1, nTamFilial + 7 ) + "4"
					(cAliasSRX)->RX_TXT 	:= cTxtReg4
				   	(cAliasSRX)->( MsUnlock() )
			   	EndIf
			EndIf 
		Next nX	
	Endif	                        
	
	dbSelectArea( "SRX" )  
	dbSetOrder( 1 )
	
	//Cria os novos campos do registro 04 e atualiza o numero de casas decimais dos campos alterados
	fAtuX14Dec()
	
EndIf

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fVerX14DecºAutor  ³Allyson M           º Data ³  14/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o parametro 14 esta com tamanho de 04 regisros  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fVerX14Dec()

Local aArea 	:= GetArea()
Local lConvert	:= .F.
Local nConvert	:= 0

dbSelectArea( "SR5" ) 
dbSetOrder( 1 )

//Procura pelo registro de controle do parametro 14
If SR5->( dbSeek( RhTamFilial(cFilial) + "X140000" ) )
	//Nova estrutura possui 4 linhas de registro
	If SR5->R5_TAMANHO == 3
		nConvert	:= 1
		//Verifica se a estrutura do SIGAGPE este atualizada na versao correta
		If ( SR5->( dbSeek( RhTamFilial(cFilial) + "X140345" ) ) .And. SR5->R5_CAMPO == "X14_PERRAT" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140344" ) ) .And. SR5->R5_CAMPO == "X14_MINGPS" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140343" ) ) .And. SR5->R5_CAMPO == "X14_RECFAT" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140342" ) ) .And. SR5->R5_CAMPO == "X14_SESCOO" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140341" ) ) .And. SR5->R5_CAMPO == "X14_CODGPS" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140340" ) ) .And. SR5->R5_CAMPO == "X14_SIMPLE" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140339" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_SENAT" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140338" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_SEST" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140337" ) ) .And. SR5->R5_CAMPO == "X14_PROVRE" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140336" ) ) .And. SR5->R5_CAMPO == "X14_CODEMP" )
			lConvert	:= .T.
			nConvert	:= 2
		EndIf
	ElseIf SR5->R5_TAMANHO == 4
		nConvert	:= 3
	EndIf
EndIf

RestArea( aArea )

//Atualiza a variavel de controle do compatibilizador 187
If IsInCallStack( "RHUPDMOD" )
	nUpdX14 := nConvert
EndIf

Return( lConvert )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAtuX14DecºAutor  ³Allyson M           º Data ³  14/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte os campos percentuais para 4 casas decimais        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fAtuX14Dec()

Local aArea := GetArea()
Local aSR5	:= {}
Local nX	:= 0

//Atualizacao do registro 04
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0345" ) )//X14_PERRAT  
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "50"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 41
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0344" ) )//X14_MINGPS
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "49"
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 31
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0343" ) )//X14_RECFAT
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "48"
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 30
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0342" ) )//X14_SESCOO 
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "47"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 22
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0341" ) )//X14_CODGPS 
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "46"
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 18
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0340" ) )//X14_SIMPLE
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "45"
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 17
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0339" ) )//X14_SENAT 
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "44"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 9
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0338" ) )//X14_SEST
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "43"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 1
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

aSR5 := {}
//		   /arq  /cpo         /ord /pos  /tp /tam/          deci/reg/deonde        /de                  /qtos          /titulo          /descricao          /pict     / valid   /usado/rela    /f3/niv /reserv /chek /chave
Aadd(aSR5,{"X14","X14_EMPRE4","38" ,""  ,"C",12,0  		,"04","RX_CODCHAVE"		,01                	,12				,"Filial"         ,"Filial"           ,"@!"  ,""          ,"" ,""      ,"","0" ,"","",""})
Aadd(aSR5,{"X14","X14_AA4"   ,"39" ,""  ,"C",04            ,0  ,"04","RX_CODCHAVE",13					,04            ,"Ano"            ,"Ano"     		  ,"9999",""          ,"" ,""      ,"","0","","",""})
Aadd(aSR5,{"X14","X14_MM4"   ,"40" ,""  ,"C",02            ,0  ,"04","RX_CODCHAVE",17					,02            ,"Mes"            ,"Mes"     		  ,"99"  ,""          ,"" ,""      ,"","0","","",""})
Aadd(aSR5,{"X14","X14_TIPOC4","41" ,""  ,"C",01            ,0  ,"04","RX_CODCHAVE",19					,01            ,"Mes"            ,"Tipo de Contrato"  ,"@!" ,""          ,"" ,""      ,"","0","","",""})
Aadd(aSR5,{"X14","X14_COD4  ","42" ,""  ,"F",01            ,0  ,"04","RX_COD"     ,20					,01            ,"Fixo"           ,"Numero do Registro","9"		,""    		,"" ,"4","","0","","",""})

For nX := 1 To Len( aSr5 )
	If SR5->( RecLock( "SR5", .T., .T. ) )
	 	SR5->R5_ARQUIVO		:= aSr5[nx, 01]
		SR5->R5_CAMPO    	:= aSr5[nx, 02]
		SR5->R5_ORDEM    	:= aSr5[nx, 03]
		SR5->R5_POSICAO  	:= aSr5[nx, 04]
		SR5->R5_TIPO     	:= aSr5[nx, 05]
		SR5->R5_TAMANHO  	:= aSr5[nx, 06]
		SR5->R5_DECIMAL  	:= aSr5[nx, 07]
		SR5->R5_REG		  	:= aSr5[nx, 08]
		SR5->R5_DEONDE	  	:= aSr5[nx, 09]
		SR5->R5_DE        	:= aSr5[nx, 10]
		SR5->R5_QUANTOS	  	:= aSr5[nx, 11]
		SR5->R5_TITULO	  	:= aSr5[nx, 12]
		SR5->R5_DESCRIC		:= aSr5[nx, 13]
		SR5->R5_PICTURE		:= aSr5[nx, 14]
		SR5->R5_VALID		:= aSr5[nx, 15]
		SR5->R5_USADO		:= aSr5[nx, 16]
		SR5->R5_RELACAO		:= aSr5[nx, 17]
		SR5->R5_F3			:= aSr5[nx, 18]
		SR5->R5_NIVEL		:= aSr5[nx, 19]
		SR5->R5_RESERV  	:= aSr5[nx, 20]
		SR5->R5_CHECK		:= aSr5[nx, 21]
		SR5->R5_CHAVE		:= aSr5[nx, 22]
	 	SR5->( MsUnlock() )
 	EndIf
Next nX

//Atualizacao do registro 03
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0337" ) )//X14_PROVRE
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_DE		:= 50
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0336" ) )//X14_CODEMP
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_DE		:= 37
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualiza a ordem para 99 para evitar chave duplicada
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0335" ) )//X14_COD3    
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "99"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualiza a ordem para 99 para evitar chave duplicada
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0334" ) )//X14_TIPOC3   
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "98"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualiza a ordem para 98 para evitar chave duplicada
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0333" ) )//X14_MM3       
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "97"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualiza a ordem para 97 para evitar chave duplicada
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0332" ) )//X14_AA3     
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "96"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualiza a ordem para 96 para evitar chave duplicada
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0331" ) )//X14_EMPRE3    
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "95"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0230" ) )//X14_TERCEI
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "35"
		SR5->R5_REG		:= "03"
		SR5->R5_DE		:= 33
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0229" ) )//X14_SECONC
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "34"
		SR5->R5_REG		:= "03"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "03"
		SR5->R5_DE		:= 25
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0228" ) )//X14_SENAR 
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "33"
		SR5->R5_REG		:= "03"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "03"
		SR5->R5_DE		:= 17
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0227" ) )//X14_FAER  
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "32"
		SR5->R5_REG		:= "03"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "03"
		SR5->R5_DE		:= 9
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0226" ) )//X14_DPC   
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "31"
		SR5->R5_REG		:= "03"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "03"
		SR5->R5_DE		:= 1
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0399" ) )//X14_COD3    
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "30"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0398" ) )//X14_TIPOC3   
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "29"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0397" ) )//X14_MM3       
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "28"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0396" ) )//X14_AA3     
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "27"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualiza a ordem para 96 para evitar chave duplicada
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0395" ) )//X14_EMPRE3    
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "26"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualizacao do registro 02
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0225" ) )//X14_SEBRAE   
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_DE		:= 49
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0224" ) )//X14_SESC    
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_DE		:= 41
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0223" ) )//X14_SENAC    
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_DE		:= 33
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0222" ) )//X14_SESI  
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_DE		:= 25
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0221" ) )//X14_SENAI      
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_DE		:= 17
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0220" ) )//X14_INCRA       
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_DE		:= 9
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0219" ) )//X14_SALEDU     
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualizacao do registro 01
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0113" ) )//X14_PROFER   
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_DE		:= 41
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0112" ) )//X14_PRO13   
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_DE		:= 33
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0111" ) )//X14_FGTS      
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_DE		:= 25
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualizacao do registro 00
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0000" ) )
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 4
		SR5->( MsUnlock() )
	EndIf
Endif

RestArea( aArea )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcertX14  ºAutor  ³Allyson M           º Data ³  31/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Corrige a estrutura do parametro 14 se estiver desatualizadoº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcertX14()

Local cAliasSR5		:= "SIGAGPE"
Local cIndChave		:= "R5_ARQUIVO+R5_REG+R5_ORDEM"	// Indice do arquivo
Local cNomArq		:= cAliasSR5 + GetDBExtension()
Local cNomeInArq	:= FileNoExt( cNomArq ) + "I"

// Apaga Indice se existir
If File( cNomeInArq + OrdBagExt() )
	FErase( cNomeInArq + OrdBagExt() )
EndIf

dbSelectArea("SR5")
dbGoTop()

//Efetua a substituicao do parametro 14 se estiver desatualizado
If SR5->( dbSeek( RhTamFilial(cFilial) + "X140000" ) ) .And. SR5->R5_TAMANHO == 3
	//Faz a delecao da estrutura antiga
	While SR5->( !EoF() .And. SR5->R5_ARQUIVO == "X14" )
		If SR5->( RecLock("SR5", .F.) )	
			SR5->( dbDelete() )
			SR5->( MsUnlock() )			
		EndIf
	    SR5->( dbSkip() )
	End While
	//Atualiza o parametro 14 com a estrutura que esta no arquivo sigagpe.dbf
	If MsOpenDbf( .T., __LocalDriver, cNomArq, cAliasSR5, .T., .F. )
		IndRegua( cAliasSR5, cNomeInArq, cIndChave )
		(cAliasSR5)->( dbSeek( "X14" ) )
		While (cAliasSR5)->( !EoF() .And. (cAliasSR5)->R5_ARQUIVO == "X14" )
			If SR5->( RecLock("SR5", .T.) )	
			 	SR5->R5_FILIAL		:= (cAliasSR5)->R5_FILIAL
			 	SR5->R5_ARQUIVO		:= (cAliasSR5)->R5_ARQUIVO
				SR5->R5_CAMPO    	:= (cAliasSR5)->R5_CAMPO
				SR5->R5_ORDEM    	:= (cAliasSR5)->R5_ORDEM
				SR5->R5_POSICAO  	:= (cAliasSR5)->R5_POSICAO 
				SR5->R5_TIPO     	:= (cAliasSR5)->R5_TIPO 
				SR5->R5_TAMANHO  	:= (cAliasSR5)->R5_TAMANHO
				SR5->R5_DECIMAL  	:= (cAliasSR5)->R5_DECIMAL 
				SR5->R5_REG		  	:= (cAliasSR5)->R5_REG
				SR5->R5_DEONDE	  	:= (cAliasSR5)->R5_DEONDE
				SR5->R5_DE        	:= (cAliasSR5)->R5_DE 
				SR5->R5_QUANTOS	  	:= (cAliasSR5)->R5_QUANTOS
				SR5->R5_TITULO	  	:= (cAliasSR5)->R5_TITULO
				SR5->R5_DESCRIC		:= (cAliasSR5)->R5_DESCRIC	
				SR5->R5_PICTURE		:= (cAliasSR5)->R5_PICTURE	
				SR5->R5_VALID		:= (cAliasSR5)->R5_VALID
				SR5->R5_USADO		:= (cAliasSR5)->R5_USADO
				SR5->R5_RELACAO		:= (cAliasSR5)->R5_RELACAO
				SR5->R5_F3			:= (cAliasSR5)->R5_F3
				SR5->R5_NIVEL		:= (cAliasSR5)->R5_NIVEL
				SR5->R5_RESERV  	:= (cAliasSR5)->R5_RESERV 
				SR5->R5_CHECK		:= (cAliasSR5)->R5_CHECK
				SR5->R5_CHAVE		:= (cAliasSR5)->R5_CHAVE
				SR5->( MsUnlock() )			
			EndIf    
	    	(cAliasSR5)->( dbSkip() )
		End While
	EndIf
EndIf

If SR5->( dbSeek( RhTamFilial(cFilial) + "X140448" ) )//X14_RECFAT
	If AllTrim( SR5->R5_VALID ) != "Pertence('NSM')"
		If SR5->( RecLock("SR5", .F.) )
			SR5->R5_VALID := "Pertence('NSM')"
			SR5->( MsUnlock() )
		EndIf
	EndIf
EndIf

Return()

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fGP150_187    ³ Autor ³ Emerson Campos   ³ Data ³ 22/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se o compatibilizador "187- Atualização dos campos ³±±
±±³          ³ do parâmetro 14 - Encargos Empresa", foi executado	      ³±± 
±±³          ³ anteriormente           									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fGP150_187()
Local lRet		:= .F.
//Verifica se a estrutura do SIGAGPE este atualizada na versao correta
dbSelectArea( "SR5" ) 
dbSetOrder( 1 )

//Procura pelo registro de controle do parametro 14
If SR5->( dbSeek( RhTamFilial(cFilial) + "X140000" ) )
	If SR5->R5_TAMANHO == 4
		If 	( SR5->( dbSeek( RhTamFilial(cFilial) + "X140443" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_SEST"   ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140444" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_SENAT"  ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140445" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_SIMPLE" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140446" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_CODGPS" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140447" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_SESCOO" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140448" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_RECFAT" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140449" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_MINGPS" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140450" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_PERRAT" .And.  SR5->R5_DE == 41 .And. SR5->R5_QUANTOS == 8)
			lRet := .T.
		EndIf
	EndIf
EndIf
Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fGP150_CTR    ³ Autor ³ Emerson Campos   ³ Data ³ 22/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se existe o campo X14_CONTRB, na estrutura do      ³±±
±±³          ³ "Parâmetro 14- Encargos Empresa"                 	      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fGP150_CTR()
Local lRet	:= .F.
//Verifica se a estrutura do SIGAGPE este atualizada na versao correta
dbSelectArea( "SR5" ) 
dbSetOrder( 1 )

//Procura pelo registro de controle do parametro 14
If SR5->( dbSeek( RhTamFilial(cFilial) + "X140000" ) )
	If 	( SR5->( dbSeek( RhTamFilial(cFilial) + "X140451" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_CONTRB"   )
		lRet	:= .T.
	EndIf
EndIf
Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fGP150EFD     ³ Autor ³ Emerson Campos   ³ Data ³ 22/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se existe o campo X14_CONTRB, na estrutura do      ³±±
±±³          ³ "Parâmetro 14- Encargos Empresa"                 	      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fGP150EFD()
Local lOk		:= .F.
Local aHelpPor	:= {}
Local aHelpIng	:= {}
Local aHelpEsp	:= {}
Local cExt		:= AllTrim(GetDBExtension())
Local cPath		:= ""

//Executa um backup do SIGAGPE, se ainda não foi aplicado o novo campo X14_CONTRB
If !fGP150_CTR()
	#IFDEF TOP
		MsCopyFile("SIGAGPE", "SIGAGPEBKP")
		MsCopyFile(RetSqlName("SRX"),RetSqlName("SRX")+"BKP")	
	#ENDIF
EndIf

//-- Verifica se a estrutura para o grupo "X61" ainda nao foi modificada
If SR5->( !dbSeek(RhTamFilial(cFilial)+"X140451") )
	RecLock("SR5",.T.,.T.)
 	SR5->R5_ARQUIVO		:= "X14"
	SR5->R5_CAMPO    	:= "X14_CONTRB"
	SR5->R5_ORDEM    	:= "51"
	SR5->R5_POSICAO  	:= "33"
	SR5->R5_TIPO     	:= "C"
	SR5->R5_TAMANHO  	:= 1
	SR5->R5_DECIMAL  	:= 0
	SR5->R5_REG		  	:= "04"
	SR5->R5_DEONDE	  	:= "RX_TXT"
	SR5->R5_DE        	:= 49
	SR5->R5_QUANTOS	  	:= 1
	SR5->R5_TITULO	  	:= "Id.Cntb.Sub."
	SR5->R5_DESCRIC		:= "Indic. Contrib. Substituida"
	SR5->R5_PICTURE		:= "9"
	SR5->R5_VALID		:= "Vazio() .OR. Pertence('123')"
	SR5->R5_USADO		:= "X"
	SR5->R5_RELACAO		:= ""
	SR5->R5_F3			:= ""
	SR5->R5_NIVEL		:= "0"
	SR5->R5_RESERV  	:= ""
	SR5->R5_CHECK		:= ""
	SR5->R5_CHAVE		:= ""
 	MsUnlock()
 	lOk := .T.		
EndIf

If lOk
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X14_CONTRB" 
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	
	//Atualiza Help do campo 
	aAdd(aHelpPor,'Informar apenas no caso da empresa ')
	aAdd(aHelpPor,'enquadrada no regime de tributação ')
	aAdd(aHelpPor,'SIMPLES, com tributação previdenciária ')
	aAdd(aHelpPor,'substituída e não substituída, o ')
	aAdd(aHelpPor,'"Indicador de Contribuição Substituída": ')
	aAdd(aHelpPor,'1=Contribuição Substituída Integralmente; ')
	aAdd(aHelpPor,'2=Contribuição não substituída; ')
	aAdd(aHelpPor,'3=Contribuição não substituída ')
	aAdd(aHelpPor,'  concomitante com contribuição ') 
	aAdd(aHelpPor,'  substituída. ')
	
	aAdd(aHelpIng,'Enter the "Substituted Contribution Indicator" ')
	aAdd(aHelpIng,'only in case of company included in SIMPLES ') 
	aAdd(aHelpIng,'taxation regime, with substituted and ')  
	aAdd(aHelpIng,'non-substituted social security taxation: ')
	aAdd(aHelpIng,'1=Contribution entirely substituted ')  
	aAdd(aHelpIng,'2=Contribution not substituted ')
	aAdd(aHelpIng,'3=Contribution not substituted concurrent ')
	aAdd(aHelpIng,'with contribution substituted.')

	
	aAdd(aHelpEsp,'Informar el  "Indicador de contribucion ')  
	aAdd(aHelpEsp,'sustituida" solo en caso de empresa que ')  
	aAdd(aHelpEsp,'se encuadra en el regimen de tributacion ')  
	aAdd(aHelpEsp,'SIMPLE, con tributacion previdenciaria ')  
	aAdd(aHelpEsp,'sustituida y no sustituida: ') 
	aAdd(aHelpEsp,'1=Contribucion sustituida integralmente; ') 
	aAdd(aHelpEsp,'2=Contribucion no sustituida; ') 
	aAdd(aHelpEsp,'3=Contribucion no sustituida simultanea ') 
	aAdd(aHelpEsp,'  con contribucion sustituida. ') 

	
	PutSX1Help("P"+"X14_CONTRB",aHelpPor,aHelpIng,aHelpEsp,.T.)
EndIf
Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³aEmpresas ºAutor  ³Equipe RH           º Data ³  21/08/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para obter grupos do usuario. 						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function aEmpresas(aEmp)

//Pesquisa por usuario
PswSeek( __cUserID, .T. )
//--Obtem os grupos do usuario
aEmp := PswRet( 1 )[1][10]   

Return(aEmp)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAccess   ºAutor  ³Equipe RH           º Data ³  21/08/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verificar se possui acesso a Filial Cadastrada.			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fAccess(aEmp,cMyFil)
Local aGrp := {}
Local lRet := .F.                                     
Local nI    

For nI:=1 to len(aEmp)
	//Se nao for grupo administrador
	If cMyFil != "@@@@"
		//Verifica os acessos do grupo
		aGrp := FWGrpEmp(aEmp[nI])
		//Verifica se o grupo possui acesso a filial informada
        If ( lRet := ( aScan( aGrp, { |aGrp| cMyFil $ aGrp } ) > 0 ) )
        	Exit
        EndIf
    ElseIf (lRet:= (cMyFil $ aEmp[nI]))
        Exit
    Endif
Next nI

Return (lRet) 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fX32Vld       ³ Autor ³ Emerson Campos   ³ Data ³ 19/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se o parâmetro 32 - Tipos de rescisões", está      ³±± 
±±³          ³ correto para receber o próximo campo.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fX32Vld()
Local lRet := .F.

//Verifica se a estrutura do SIGAGPE este atualizada na versao correta
dbSelectArea( "SR5" ) 
dbSetOrder( 1 )

//Procura pelo registro de controle do parametro 14
If SR5->( dbSeek( RhTamFilial(cFilial) + "X320000" ) )
	If SR5->R5_TAMANHO == 1
		If 	( SR5->( dbSeek( RhTamFilial(cFilial) + "X320120" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X32_PGTEXP" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X320121" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X32_DESEXP" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X320122" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X32_MTADIS" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X320123" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X32_SDOSAL" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X320124" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X32_NOMSAC" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X320125" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X32_CODHOM" .And.  SR5->R5_DE == 57 .And. SR5->R5_QUANTOS == 3)
			lRet := .T.
		EndIf
	EndIf
EndIf
Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fGpMotDesVld  ³ Autor ³ Emerson Campos   ³ Data ³ 18/09/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se existe o campo X32_MOTDES, na estrutura do      ³±±
±±³          ³ "Parametro 32- Tipos de Rescisão" para o eSocial    	      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fGpMotDesVld()
Local lRet	:= .F.
//Verifica se a estrutura do SIGAGPE este atualizada na versao correta
dbSelectArea( "SR5" ) 
dbSetOrder( 1 )

//Procura pelo registro de controle do parametro 14
If SR5->( dbSeek( RhTamFilial(cFilial) + "X320000" ) )
	If 	( SR5->( dbSeek( RhTamFilial(cFilial) + "X320126" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X32_MOTDES"   )
		lRet	:= .T.
	EndIf
EndIf
Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fInsX32MotDes ³ Autor ³ Emerson Campos   ³ Data ³ 19/09/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se existe o campo X32_MOTDES, na estrutura do      ³±±
±±³          ³ "Parâmetro 32- Tipos de Rescisão"                 	      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fInsX32MotDes()
Local lOk		:= .F.
Local aHelpPor	:= {}
Local aHelpIng	:= {}
Local aHelpEsp	:= {}
Local cExt		:= AllTrim(GetDBExtension())
Local cPath		:= ""

//Executa um backup do SIGAGPE, se ainda não foi aplicado o novo campo X14_CONTRB
If !fGpMotDesVld()
	#IFDEF TOP
		MsCopyFile("SIGAGPE", "SIGAGPEBKP")
		MsCopyFile(RetSqlName("SRX"),RetSqlName("SRX")+"BKP")	
	#ENDIF
EndIf

//-- Verifica se a estrutura para o grupo "X32" ainda nao foi modificada
If SR5->( !dbSeek(RhTamFilial(cFilial)+"X320126") )
	RecLock("SR5",.T.,.T.)
 	SR5->R5_ARQUIVO		:= "X32"
	SR5->R5_CAMPO    	:= "X32_MOTDES"
	SR5->R5_ORDEM    	:= "26"
	SR5->R5_POSICAO  	:= "24"
	SR5->R5_TIPO     	:= "C"
	SR5->R5_TAMANHO  	:= 1
	SR5->R5_DECIMAL  	:= 0
	SR5->R5_REG		  	:= "01"
	SR5->R5_DEONDE	  	:= "RX_TXT"
	SR5->R5_DE        	:= 60
	SR5->R5_QUANTOS	  	:= 1
	SR5->R5_TITULO	  	:= "Mot.eSocial"
	SR5->R5_DESCRIC		:= "Motivo Desligamento eSocial"
	SR5->R5_PICTURE		:= "@!"
	SR5->R5_VALID		:= "Vazio() .OR. ValidRCC('S056',M->X32_MOTDES,1,1)"
	SR5->R5_USADO		:= "X"
	SR5->R5_RELACAO		:= ""
	SR5->R5_F3			:= "S56"
	SR5->R5_NIVEL		:= "0"
	SR5->R5_RESERV  	:= ""
	SR5->R5_CHECK		:= ""
	SR5->R5_CHAVE		:= ""
 	MsUnlock()
 	lOk := .T.		
EndIf

If lOk
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X32_MOTDES" 
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	
	//Atualiza Help do campo 
	          //1.......10........20........30........40
	aHelpPor:={'Informar o código do motivo de ',;
				'desligamento conforme abaixo: ',;
				'01-Rescisão com justa causa, por ',; 
				'iniciativa do empregador; ',;
				'02-Rescisão sem justa causa, por ',;
				'iniciativa iniciativa do empregador',;
				'03-Rescisão antecipada do contrato a ',;
				'termo; ',;
				'04-Rescisão por culpa recíproca ou ',;
				'força maior; ',;
				'05-Rescisão por término do contrato ',; 
				'a termo; ',;
				'06-Rescisão sem justa causa do ',; 
				'contrato de trabalho do empregado ',; 
				'doméstico, por iniciativa do empregador; ',;
				'07-Rescisão do contrato de trabalho por ',; 
				'iniciativa do empregado; ',;
				'08-Rescisão a pedido do empregado ou por  ',;
				'iniciativa do empregador, com justa ',; 
				'causa, no caso de empregado não optante, ',; 
				'com menos de um ano de serviço; ',;
				'09-Rescisão do contrato de trabalho por ',; 
				'morte do empregado; ',;
				'10-Rescisão do contrato de trabalho por ',; 
				'morte do empregado por acidente do  ',;
				'trabalho; ',;
				'11-Transferência de empregado para ',; 
				'outra empresa do mesmo grupo ',;
				'empresarial que tenha assumido os ',; 
				'encargos trabalhistas, sem que tenha ',; 
				'havido rescisão de contrato de trabalho; ',;
				'12-Transferência de empregado para outra ',;
				'empresa que tenha assumido os encargos ',; 
				'trabalhistas por motivo de sucessão, ',; 
				'sem que tenha havido rescisão de ',;
				'contrato de trabalho; ',;
				'13-Rescisão por encerramento da empresa, ',; 
				'de seus estabelecimentos ou supressão ',; 
				'de parte de suas atividades; ',;
				'14-Rescisão por Término da Cessão; ',;
				'15-Declaração de nulidade do contrato de ',; 
				'trabalho por infringência ao inciso II ',; 
				'do art. 37 da Constituição Federal, ',;
				'quando mantido o direito ao salário; ',;
				'16-Reforma de Militar para Reserva; ',;
				'17-Rescisão Indireta do Contrato de ',; 
				'Trabalho, reconhecida pela Justiça ',; 
				'do Trabalho; ',;
				'18-Aposentadoria Compulsória.'}
	
		      //1.......10........20........30........40
	aHelpEsp:= {'Informar o código do motivo de ',;
				'desligamento conforme abaixo: ',;
				'01-Rescisão com justa causa, por ',; 
				'iniciativa do empregador; ',;
				'02-Rescisão sem justa causa, por ',;
				'iniciativa iniciativa do empregador',;
				'03-Rescisão antecipada do contrato a ',;
				'termo; ',;
				'04-Rescisão por culpa recíproca ou ',;
				'força maior; ',;
				'05-Rescisão por término do contrato ',; 
				'a termo; ',;
				'06-Rescisão sem justa causa do ',; 
				'contrato de trabalho do empregado ',; 
				'doméstico, por iniciativa do empregador; ',;
				'07-Rescisão do contrato de trabalho por ',; 
				'iniciativa do empregado; ',;
				'08-Rescisão a pedido do empregado ou por  ',;
				'iniciativa do empregador, com justa ',; 
				'causa, no caso de empregado não optante, ',; 
				'com menos de um ano de serviço; ',;
				'09-Rescisão do contrato de trabalho por ',; 
				'morte do empregado; ',;
				'10-Rescisão do contrato de trabalho por ',; 
				'morte do empregado por acidente do  ',;
				'trabalho; ',;
				'11-Transferência de empregado para ',; 
				'outra empresa do mesmo grupo ',;
				'empresarial que tenha assumido os ',; 
				'encargos trabalhistas, sem que tenha ',; 
				'havido rescisão de contrato de trabalho; ',;
				'12-Transferência de empregado para outra ',;
				'empresa que tenha assumido os encargos ',; 
				'trabalhistas por motivo de sucessão, ',; 
				'sem que tenha havido rescisão de ',;
				'contrato de trabalho; ',;
				'13-Rescisão por encerramento da empresa, ',; 
				'de seus estabelecimentos ou supressão ',; 
				'de parte de suas atividades; ',;
				'14-Rescisão por Término da Cessão; ',;
				'15-Declaração de nulidade do contrato de ',; 
				'trabalho por infringência ao inciso II ',; 
				'do art. 37 da Constituição Federal, ',;
				'quando mantido o direito ao salário; ',;
				'16-Reforma de Militar para Reserva; ',;
				'17-Rescisão Indireta do Contrato de ',; 
				'Trabalho, reconhecida pela Justiça ',; 
				'do Trabalho; ',;
				'18-Aposentadoria Compulsória.'}

			   //1.......10........20........30........40
	aHelpIng:= {'Informar o código do motivo de ',;
				'desligamento conforme abaixo: ',;
				'01-Rescisão com justa causa, por ',; 
				'iniciativa do empregador; ',;
				'02-Rescisão sem justa causa, por ',;
				'iniciativa iniciativa do empregador',;
				'03-Rescisão antecipada do contrato a ',;
				'termo; ',;
				'04-Rescisão por culpa recíproca ou ',;
				'força maior; ',;
				'05-Rescisão por término do contrato ',; 
				'a termo; ',;
				'06-Rescisão sem justa causa do ',; 
				'contrato de trabalho do empregado ',; 
				'doméstico, por iniciativa do empregador; ',;
				'07-Rescisão do contrato de trabalho por ',; 
				'iniciativa do empregado; ',;
				'08-Rescisão a pedido do empregado ou por  ',;
				'iniciativa do empregador, com justa ',; 
				'causa, no caso de empregado não optante, ',; 
				'com menos de um ano de serviço; ',;
				'09-Rescisão do contrato de trabalho por ',; 
				'morte do empregado; ',;
				'10-Rescisão do contrato de trabalho por ',; 
				'morte do empregado por acidente do  ',;
				'trabalho; ',;
				'11-Transferência de empregado para ',; 
				'outra empresa do mesmo grupo ',;
				'empresarial que tenha assumido os ',; 
				'encargos trabalhistas, sem que tenha ',; 
				'havido rescisão de contrato de trabalho; ',;
				'12-Transferência de empregado para outra ',;
				'empresa que tenha assumido os encargos ',; 
				'trabalhistas por motivo de sucessão, ',; 
				'sem que tenha havido rescisão de ',;
				'contrato de trabalho; ',;
				'13-Rescisão por encerramento da empresa, ',; 
				'de seus estabelecimentos ou supressão ',; 
				'de parte de suas atividades; ',;
				'14-Rescisão por Término da Cessão; ',;
				'15-Declaração de nulidade do contrato de ',; 
				'trabalho por infringência ao inciso II ',; 
				'do art. 37 da Constituição Federal, ',;
				'quando mantido o direito ao salário; ',;
				'16-Reforma de Militar para Reserva; ',;
				'17-Rescisão Indireta do Contrato de ',; 
				'Trabalho, reconhecida pela Justiça ',; 
				'do Trabalho; ',;
				'18-Aposentadoria Compulsória.'}	
	PutSX1Help("P"+"X32_MOTDES",aHelpPor,aHelpIng,aHelpEsp,.T.)
EndIf
Return lOk
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fValdHelp ³ Autor ³Equipe RH			 	³ Data ³18/10/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valid Help item idenizacao em parametro 32       	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fVldHelp(cInden)
Local aArea := GetArea()
Local cCodInd := ""
Local lRet	:= .T.

If cPaisLoc == "BRA"
	dbSelectArea("SRX")
	SRX->(dbSetOrder(2)) //RX_TIP+RX_COD
	If SRX->(dbSeek("32"))
		While SRX->(!Eof()) .And. SRX->RX_TIP == "32"
			If cInden <> "N" .And. cInden <> "S"
				Help(" ",1,"VALIDIND")
				Return (.F.)
			EndIf
		DbSkip()	
		EndDo		
	Endif
Endif

RestArea( aArea )

Return (lRet)       

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fGpTipPonVld  ³ Autor ³ Antonio Carmo    ³ Data ³ 14/01/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se existe o campo X45_TIPPON, na estrutura do      ³±±
±±³          ³ "Parametro 45- Parametros RAIS"                     	      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fGpTipPonVld()
Local lRet	:= .F.
//Verifica se a estrutura do SIGAGPE este atualizada na versao correta
dbSelectArea( "SR5" ) 
dbSetOrder( 1 )

//Procura pelo registro de controle do parametro 14
If SR5->( dbSeek( RhTamFilial(cFilial) + "X450000" ) )
	If 	( SR5->( dbSeek( RhTamFilial(cFilial) + "X450119" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X45_TIPPON"   )
		lRet	:= .T.
	EndIf
EndIf
Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fInsX45TipPon ³ Autor ³ Anotnio Carmo    ³ Data ³ 14/01/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se existe o campo X45_TIPPON, na estrutura do      ³±±
±±³          ³ "Parâmetro 45- Parametros RAIS"                   	      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fInsX45TipPon()
Local lOk		:= .F.
Local aHelpPor	:= {}
Local aHelpIng	:= {}
Local aHelpEsp	:= {}
Local cExt		:= AllTrim(GetDBExtension())
Local cPath		:= ""

//Executa um backup do SIGAGPE, se ainda não foi aplicado o novo campo X45_TIPPON
If !fGpTipPonVld()
	#IFDEF TOP
		MsCopyFile("SIGAGPE", "SIGAGPEBKP")
		MsCopyFile(RetSqlName("SRX"),RetSqlName("SRX")+"BKP")	
	#ENDIF
EndIf

//-- Verifica se a estrutura para o grupo "X45" ainda nao foi modificada
If SR5->( !dbSeek(RhTamFilial(cFilial)+"X450119") )
	RecLock("SR5",.T.,.T.)
 	SR5->R5_ARQUIVO		:= "X45"
	SR5->R5_CAMPO    	:= "X45_TIPPON"
	SR5->R5_ORDEM    	:= "19"
	SR5->R5_POSICAO  	:= "16"
	SR5->R5_TIPO     	:= "C"
	SR5->R5_TAMANHO  	:= 2
	SR5->R5_DECIMAL  	:= 0
	SR5->R5_REG		  	:= "01"
	SR5->R5_DEONDE	  	:= "RX_TXT"
	SR5->R5_DE        	:= 59
	SR5->R5_QUANTOS	  	:= 2
	SR5->R5_TITULO	  	:= "Tipo Ponto"
	SR5->R5_DESCRIC		:= "Tipo Registro do Ponto"
	SR5->R5_PICTURE		:= "99"
	SR5->R5_VALID		:= "NaoVazio() .OR. Pertence('00|01|02|03|04|05|06')"
	SR5->R5_USADO		:= "X"
	SR5->R5_RELACAO		:= ""
	SR5->R5_F3			:= "PON"
	SR5->R5_NIVEL		:= "0"
	SR5->R5_RESERV  	:= ""
	SR5->R5_CHECK		:= ""
	SR5->R5_CHAVE		:= ""
 	MsUnlock()
 	lOk := .T.		
EndIf

If lOk
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X45_TIPPON" 
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	
	//Atualiza Help do campo 
				 //1.......10........20........30........40
	aAdd(aHelpPor,'Informar o Tipo do controle    ')
	aAdd(aHelpPor,'adotado para marcação do Ponto:')
	aAdd(aHelpPor,'00-Sem Informação (Somente para ') 
	aAdd(aHelpPor,'Empresas sem Vínculos); ')
	aAdd(aHelpPor,'01-Estabelecimento não adotou   ')
	aAdd(aHelpPor,'sistema de controle de ponto porque ')
	aAdd(aHelpPor,'em nenhum mês do ano-base possuía mais ')
	aAdd(aHelpPor,'de 10 trabalhadores celetistas ativos; ')
	aAdd(aHelpPor,'02-Estabelecimento adotou sistema ')
	aAdd(aHelpPor,'manual; ')
	aAdd(aHelpPor,'03-Estabelecimento adotou sistema ')
	aAdd(aHelpPor,'mecânico; ')
	aAdd(aHelpPor,'04-Estabelecimento adotou Sistema ') 
	aAdd(aHelpPor,'de Registro Eletrônico de Ponto ')
	aAdd(aHelpPor,'- SREP (Portaria 1.510/2009);  ')
	aAdd(aHelpPor,'05-Estabelecimento adotou sistema  ') 
	aAdd(aHelpPor,'não eletrônico alternativo previsto ') 
	aAdd(aHelpPor,'no art.1º da Portaria 373/2011; ')
	aAdd(aHelpPor,'06-Estabelecimento adotou sistema ') 
	aAdd(aHelpPor,'eletrônico alternativo previsto ')
	aAdd(aHelpPor,'na Portaria 373/2011; ')
	
	
	PutSX1Help("P"+"X45_TIPPON",aHelpPor,aHelpIng,aHelpEsp,.T.)
EndIf
Return lOk

/*                                 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fX45TipPon ³ Autor ³ Mohanad Odeh         ³ Data ³ 08/01/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exibir os codigos para escolher Tipo de Ponto Eletronico   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEM520, GPEM530                                           ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fX45TipPon()
Local cTitulo  		:= OemToAnsi(STR0054) // "Tipo de Ponto Eletronico"
Local MvPar    		:= &(ReadVar())
Local MvParDef 		:= "" 
Local MvStrRet		:= ""
Local lRet     		:= .T. 
Local l1Elem   		:= .F.  
Local nTipo			:= 0
Local aArea			:= GetArea()

Private aTipPon	:= {}

VAR_IXB := MvPar

aTipPon := {;                  
OemToAnsi(STR0047),; //"00 - Sem Informação (Somente para Empresas sem Vínculos)"
OemToAnsi(STR0048),; //"01 - Estabelecimento não adotou sistema de controle de ponto porque em nenhum mês do ano-base possuía mais de 10 trabalhadores celetistas ativos"
OemToAnsi(STR0049),; //"02 - Estabelecimento adotou sistema manual"
OemToAnsi(STR0050),; //"03 - Estabelecimento adotou sistema mecânico"
OemToAnsi(STR0051),; //"04 - Estabelecimento adotou Sistema de Registro Eletrônico de Ponto - SREP (Portaria 1.510/2009"
OemToAnsi(STR0052),; //"05 - Estabelecimento adotou sistema não eletrônico alternativo previsto no art.1º da Portaria 373/2011"
OemToAnsi(STR0053)} //"06 - Estabelecimento adotou sistema eletrônico alternativo previsto na Portaria 373/2011"

MvParDef := "00010203040506"

If f_Opcoes(@MvPar,cTitulo,aTipPon,MvParDef,,,l1Elem,2,1)
	For nTipo := 1 To Len(MvPar)
		If (SubStr(MvPar, nTipo, 1) # "*")
			MvStrRet += SubStr(mvpar, nTipo, 1)
		Else
			MvStrRet += Space(1)
		Endif
	Next nTipo
	VAR_IXB := AllTrim(MvStrRet)
EndIf

RestArea(aArea)
Return(lRet)

